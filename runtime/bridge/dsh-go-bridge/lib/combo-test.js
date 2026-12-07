// Combo member probe: sends a tiny request to each member and returns a report.
// Uses the engine's prepareCompanionAuxiliaryCall so it works for all protocols.

const PROBE_SYSTEM = 'Answer with the result only.';
const PROBE_INPUT = '1+1=?';
const PROBE_MAX_TOKENS = 64;
const PROBE_TIMEOUT_MS = 20000;
const PROBE_CONCURRENCY = 3;

/** Runs a tiny probe on a single member. Returns a structured result. */
export async function probeMember(llm, member, signal) {
  const controller = new AbortController();
  const timeout = setTimeout(() => controller.abort(), PROBE_TIMEOUT_MS);
  const memberSignal = signal
    ? AbortSignal.any([signal, controller.signal])
    : controller.signal;

  const started = Date.now();
  let text = '';
  let finishReason = null;

  try {
    const call = await llm.prepareCompanionAuxiliaryCall(
      { provider: member.provider, model: member.model, maxTokens: PROBE_MAX_TOKENS },
      memberSignal,
      { guard: () => memberSignal.throwIfAborted(), observe: () => {} },
    );

    for await (const chunk of call.stream({ system: PROBE_SYSTEM, input: PROBE_INPUT })) {
      if (chunk.type === 'text-delta' || chunk.type === 'reasoning-delta') {
        text += chunk.text;
      }
      if (chunk.type === 'finish') {
        finishReason = chunk.reason;
        break;
      }
    }
    const ok = finishReason?.kind === 'stop' || finishReason?.kind === 'max-tokens';
    const latencyMs = Date.now() - started;

    return {
      provider: member.provider,
      model: member.model,
      ok: ok && text.trim().length > 0,
      latencyMs,
      code: finishReason?.failure?.code ?? null,
      message: finishReason?.failure?.message ?? (ok ? 'ok' : 'no response'),
      text: text.slice(0, 120),
    };
  } catch (error) {
    const latencyMs = Date.now() - started;
    let code = 'TRANSPORT';
    let message = String(error?.message ?? error);
    if (error?.name === 'AbortError' || error?.name === 'TimeoutError' || message.includes('timeout')) {
      code = 'TIMEOUT';
      message = 'timed out';
    }
    return {
      provider: member.provider,
      model: member.model,
      ok: false,
      latencyMs,
      code,
      message,
      text: '',
    };
  } finally {
    clearTimeout(timeout);
  }
}

/** Probes all members with limited concurrency. Returns array of results in the same order. */
export async function testComboMembers(llm, members, { signal } = {}) {
  if (!llm || typeof llm.prepareCompanionAuxiliaryCall !== 'function') {
    throw new Error('llm service unavailable: prepareCompanionAuxiliaryCall not found');
  }
  const results = new Array(members.length);
  let next = 0;
  const workers = Array.from(
    { length: Math.min(PROBE_CONCURRENCY, members.length) },
    async () => {
      while (true) {
        const i = next++;
        if (i >= members.length) return;
        results[i] = await probeMember(llm, members[i], signal);
      }
    },
  );
  await Promise.all(workers);
  return results;
}