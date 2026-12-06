// A virtual LLM provider: one combo name, several provider/model routes tried in
// order. The adapter lives inside the engine, so sessions, streaming and the
// model catalog see an ordinary provider (`combo`) and an ordinary model (the
// combo name). A member is skipped for a while after a retryable failure.
//
// Only failures before the first visible chunk fall through. Once the UI has
// seen text, reasoning or a tool call, the failure is passed on: falling back
// would print a second answer over the first one.
import {COMBO_PROVIDER, findCombo, readStore} from './combo-store.js';

export const name = 'dsh-llm-combo';
export const inject = ['llm'];

// A member that fails before visible output falls through to the next one. The
// engine has many provider-specific error codes, so the combo does not try to
// enumerate them: any failure is worth another member. Cooldown is applied only
// to codes that mean the route itself is unavailable for a while.
const COOLDOWN = new Set([
  'EMPTY_RESPONSE',
  'RATE_LIMIT',
  'SERVER',
  'TIMEOUT',
  'TRANSPORT',
  'QUOTA',
  'ACCOUNT_QUOTA',
  'INVALID_CREDENTIAL',
  'MISSING_CREDENTIAL',
  // A member whose provider or model was removed or re-configured is stale,
  // not a reason to fail the whole combo.
  'NO_ADAPTER',
  'INVALID_MODEL_INFO',
  'INVALID_MODEL_CONTEXT',
]);
const VISIBLE = new Set(['text-delta', 'reasoning-delta', 'tool-call-delta']);

/** `${provider}/${model}` -> epoch ms until which a failed member is skipped. */
const cooling = new Map();
/** `${provider}/${model}` -> EWMA time to first visible delta, in ms. */
const latency = new Map();
/** Combo name -> next starting offset for round-robin. */
const rotation = new Map();

export function apply(ctx) {
  const adapter = createAdapter(ctx);
  ctx.llm.registerAdapter([COMBO_PROVIDER], adapter);
}

function createAdapter(ctx) {
  return {
    providerInfo(provider) {
      return {id: provider, name: 'Combo'};
    },

    // dsh-llm calls this while registering every adapter. The combo has no
    // retry policy of its own; each member keeps its provider's defaults.
    providerRetryPolicy() {},

    // Images are forwarded to the member that streams. These are the
    // LlmAdapter defaults, so a combo selected with an image does not fail
    // before a member has a chance to handle it.
    imageRequestPricing() {},
    imageRequestTarget(_provider, _model, image) {
      return {width: image.width, height: image.height, maxBytes: image.bytes};
    },

    listModels(provider) {
      const store = readStore();
      return store.combos.map((combo) => ({
        provider,
        id: combo.name,
        name: combo.name,
        description: `${combo.models.length} model${combo.models.length === 1 ? '' : 's'}, fallback in order`,
      }));
    },

    resolveModel(provider, model, signal) {
      const combo = requireCombo(model);
      return resolveInfo(ctx, provider, combo, signal);
    },

    async prepareCall(provider, model, signal) {
      const combo = requireCombo(model);
      const info = await resolveInfo(ctx, provider, combo, signal);
      return {model: info, stream: (options) => streamCombo(ctx, combo, options)};
    },

    stream(options) {
      return streamCombo(ctx, requireCombo(options.model), options);
    },
  };
}

function requireCombo(model) {
  const combo = findCombo(readStore(), model);
  if (combo === undefined) throw new Error(`combo "${model}" is not configured on this host`);
  return combo;
}

/** The combo's context window is the smallest one among its members. */
async function resolveInfo(ctx, provider, combo, signal) {
  const lookups = await Promise.allSettled(
    combo.models.map((member) => ctx.llm.resolveModelInfo(member.provider, member.model, signal)),
  );
  let contextWindow;
  for (const result of lookups) {
    if (result.status !== 'fulfilled') continue;
    const window = result.value.context?.contextWindow;
    if (Number.isInteger(window) && window > 0 && (contextWindow === undefined || window < contextWindow)) {
      contextWindow = window;
    }
  }
  return {
    provider,
    id: combo.name,
    name: combo.name,
    description: `${combo.models.length} model${combo.models.length === 1 ? '' : 's'}, fallback in order`,
    ...(contextWindow === undefined ? {} : {context: {contextWindow}}),
  };
}

function memberKey(member) {
  return `${member.provider}\u0000${member.model}`;
}

function isCooling(member, now) {
  const until = cooling.get(memberKey(member));
  return until !== undefined && until > now;
}

function markFailed(member, seconds, now) {
  if (seconds <= 0) return;
  cooling.set(memberKey(member), now + seconds * 1000);
}

function markSucceeded(member) {
  cooling.delete(memberKey(member));
}

function recordLatency(member, ms) {
  const key = memberKey(member);
  const previous = latency.get(key);
  latency.set(key, previous === undefined ? ms : previous * 0.7 + ms * 0.3);
}

function shuffled(members) {
  const out = [...members];
  for (let i = out.length - 1; i > 0; i -= 1) {
    const j = Math.floor(Math.random() * (i + 1));
    [out[i], out[j]] = [out[j], out[i]];
  }
  return out;
}

function finishError(code, message) {
  return {type: 'finish', reason: {kind: 'error', failure: {code, message}}};
}

function finishAborted() {
  return {type: 'finish', reason: {kind: 'aborted', failure: {code: 'ABORTED', message: 'cancelled'}}};
}

/**
 * Member order: healthy routes first, cooling routes last (a full outage must
 * not make the combo permanently unusable). The configured strategy only
 * reorders the healthy group; original order is the tie-breaker.
 */
function order(combo, now) {
  const healthy = [];
  const coolingNow = [];
  for (const member of combo.models) (isCooling(member, now) ? coolingNow : healthy).push(member);

  switch (combo.strategy) {
    case 'round-robin': {
      if (healthy.length > 1) {
        const offset = (rotation.get(combo.name) ?? 0) % healthy.length;
        rotation.set(combo.name, (offset + 1) % healthy.length);
        healthy.push(...healthy.splice(0, offset));
      }
      break;
    }
    case 'random':
      healthy.splice(0, healthy.length, ...shuffled(healthy));
      break;
    case 'fastest':
      healthy.sort((a, b) => (latency.get(memberKey(a)) ?? Number.POSITIVE_INFINITY)
        - (latency.get(memberKey(b)) ?? Number.POSITIVE_INFINITY));
      break;
    default:
      break;
  }

  return [...healthy, ...coolingNow];
}

async function* streamCombo(ctx, combo, options) {
  const now = Date.now();
  let lastFailure;

  for (const member of order(combo, now)) {
    if (options.signal?.aborted) {
      yield finishAborted();
      return;
    }

    let committed = false;
    let firstVisibleAt;
    const memberStarted = Date.now();
    const buffered = [];
    let finish;
    let failure;
    let failed = false;

    try {
      const inner = ctx.llm.stream({
        ...options,
        provider: member.provider,
        model: member.model,
        reasoningEffort: undefined,
      });
      for await (const chunk of inner) {
        if (chunk.type === 'finish') {
          finish = chunk;
          break;
        }
        if (VISIBLE.has(chunk.type)) {
          if (firstVisibleAt === undefined) firstVisibleAt = Date.now();
          if (!committed) {
            committed = true;
            for (const held of buffered) yield held;
            buffered.length = 0;
          }
          yield chunk;
          continue;
        }
        if (committed) yield chunk;
        else buffered.push(chunk);
      }
    } catch (error) {
      failure = finishError('TRANSPORT', String(error?.message ?? error));
      failed = true;
    }

    if (!failed) {
      if (finish?.reason?.kind === 'aborted') {
        if (options.signal?.aborted) {
          if (!committed) for (const held of buffered) yield held;
          yield finish;
          return;
        }
        // A member's own watchdog abort (idle timeout) is worth retrying.
        failure = finish;
        failed = true;
      } else if (finish?.reason?.kind === 'error') {
        failure = finish;
        failed = true;
      } else if (finish === undefined) {
        failure = finishError('EMPTY_RESPONSE', `${member.provider}/${member.model} ended without a result`);
        failed = true;
      } else if (!committed) {
        // A stop with no visible content is an empty answer, not a success.
        failure = finishError('EMPTY_RESPONSE', `${member.provider}/${member.model} returned no content`);
        failed = true;
      }
    }

    if (!failed) {
      if (!committed) for (const held of buffered) yield held;
      if (firstVisibleAt !== undefined) recordLatency(member, firstVisibleAt - memberStarted);
      markSucceeded(member);
      yield finish;
      return;
    }

    const code = failure?.reason?.failure?.code ?? 'TRANSPORT';
    if (committed) {
      markFailed(member, combo.cooldownSeconds, Date.now());
      yield failure;
      return;
    }
    if (COOLDOWN.has(code)) markFailed(member, combo.cooldownSeconds, Date.now());
    lastFailure = failure;
  }

  yield lastFailure ?? finishError('EMPTY_RESPONSE', `combo "${combo.name}" has no usable model`);
}
