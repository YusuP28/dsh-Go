// Model combos: the JSON store, the provider adapter's fallback/cooldown rules,
// and the bridge route. No engine packages: `ctx.llm` is a two-method fake.
//   node --test runtime/tests/combo-adapter.test.mjs
import assert from 'node:assert/strict';
import { mkdtempSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { after, test } from 'node:test';
import { apply } from '../bridge/dsh-go-bridge/lib/combo.js';
import { COMBO_ROUTE, createComboRoutes } from '../bridge/dsh-go-bridge/lib/combo-http.js';
import {
  ComboStoreError,
  emptyStore,
  findCombo,
  normalizeStore,
  readStore,
  writeStore,
} from '../bridge/dsh-go-bridge/lib/combo-store.js';

const home = mkdtempSync(join(tmpdir(), 'dsh-combo-'));
process.env.DSH_HOME = home;
after(() => rmSync(home, { recursive: true, force: true }));

const combo = (name, models, cooldownSeconds = 60) => ({ name, cooldownSeconds, models });
const ref = (provider, model) => ({ provider, model });
const finish = (reason) => ({ type: 'finish', reason });
const delta = (text) => ({ type: 'text-delta', text });
const errorFinish = (code, message = code) => finish({ kind: 'error', failure: { code, message } });
const stop = () => finish({ kind: 'stop' });

function write(combos) {
  writeStore({ ...emptyStore(), combos });
}

async function collect(iterable) {
  const out = [];
  for await (const chunk of iterable) out.push(chunk);
  return out;
}

/**
 * `routes` maps `${provider}/${model}` to a list of chunks (or to a function
 * returning them). The stream records every dispatch in `calls`.
 */
function adapterFor(routes, { contexts = {}, calls = [] } = {}) {
  let adapter;
  const ctx = {
    llm: {
      registerAdapter(providers, value) {
        assert.deepEqual(providers, ['combo']);
        adapter = value;
      },
      resolveModelInfo(provider, model) {
        return Promise.resolve({
          provider,
          id: model,
          name: model,
          ...(contexts[`${provider}/${model}`] === undefined
            ? {}
            : { context: { contextWindow: contexts[`${provider}/${model}`] } }),
        });
      },
      stream(options) {
        calls.push(`${options.provider}/${options.model}`);
        const entry = routes[`${options.provider}/${options.model}`];
        if (entry === undefined) throw new Error(`unexpected route ${options.provider}/${options.model}`);
        return (async function* () {
          for (const chunk of typeof entry === 'function' ? entry(options) : entry) yield chunk;
        })();
      },
    },
  };
  apply(ctx);
  return { adapter, calls };
}

test('registers the adapter surface the engine calls', () => {
  // dsh-llm's prepareRoutes() calls providerRetryPolicy() while registering,
  // and image requests read the two pricing/target hooks synchronously. A
  // plain object missing any of them makes the whole combo plugin fail to load.
  let adapter;
  const image = { width: 640, height: 480, bytes: 4096 };
  apply({
    llm: {
      registerAdapter(providers, value) {
        assert.deepEqual(providers, ['combo']);
        assert.equal(value.providerRetryPolicy('combo'), undefined);
        assert.equal(value.imageRequestPricing('combo', 'utama'), undefined);
        assert.deepEqual(value.imageRequestTarget('combo', 'utama', image), {
          width: 640,
          height: 480,
          maxBytes: 4096,
        });
        adapter = value;
      },
    },
  });
  assert.equal(typeof adapter.listModels, 'function');
});

test('store round-trips and keeps the revision', () => {
  const path = join(home, 'roundtrip.json');
  const saved = writeStore({ ...emptyStore(), combos: [combo('utama', [ref('a', 'x'), ref('b', 'y')])] }, path);
  assert.equal(saved.revision, 0);
  assert.equal(saved.v, 1);
  const read = readStore(path);
  assert.deepEqual(read, saved);
  assert.equal(findCombo(read, 'utama').models.length, 2);
  assert.equal(findCombo(read, 'missing'), undefined);
});

test('store validation rejects shapes the adapter cannot route', () => {
  const bad = [
    { ...emptyStore(), combos: [combo('a/b', [ref('a', 'x')])] },
    { ...emptyStore(), combos: [combo('x', [])] },
    { ...emptyStore(), combos: [combo('x', [ref('a', 'x'), ref('a', 'x')])] },
    { ...emptyStore(), combos: [combo('x', [ref('combo', 'y')])] },
    { ...emptyStore(), combos: [combo('x', [ref('a', 'x')], -1)] },
    { ...emptyStore(), combos: [combo('x', [ref('a', 'x')]), combo('x', [ref('b', 'y')])] },
    { ...emptyStore(), combos: [{ name: 'x', mode: 'parallel', models: [ref('a', 'x')] }] },
  ];
  for (const value of bad) assert.throws(() => normalizeStore(value), ComboStoreError);
  assert.throws(() => normalizeStore({ v: 2, combos: [] }), ComboStoreError);
});

test('catalog lists one model per combo', () => {
  write([combo('utama', [ref('a', 'x')]), combo('cepat', [ref('b', 'y')])]);
  const { adapter } = adapterFor({});
  assert.deepEqual(adapter.listModels('combo').map((m) => m.id), ['utama', 'cepat']);
  assert.equal(adapter.listModels('combo')[0].provider, 'combo');
});

test('a retryable failure before output falls through to the next member', async () => {
  write([combo('utama', [ref('f1', 'x'), ref('f2', 'y')])]);
  const { adapter, calls } = adapterFor({
    'f1/x': [errorFinish('RATE_LIMIT')],
    'f2/y': [delta('halo'), stop()],
  });
  const prepared = await adapter.prepareCall('combo', 'utama');
  assert.deepEqual(await collect(prepared.stream({ provider: 'combo', model: 'utama' })), [delta('halo'), stop()]);
  assert.deepEqual(calls, ['f1/x', 'f2/y']);
});

test('a failure after visible output is passed on, not replaced', async () => {
  write([combo('utama', [ref('v1', 'x'), ref('v2', 'y')])]);
  const { adapter, calls } = adapterFor({
    'v1/x': [delta('setengah'), errorFinish('SERVER')],
    'v2/y': [delta('jawaban lain'), stop()],
  });
  const prepared = await adapter.prepareCall('combo', 'utama');
  const out = await collect(prepared.stream({ provider: 'combo', model: 'utama' }));
  assert.deepEqual(out.map((c) => c.type), ['text-delta', 'finish']);
  assert.equal(out[1].reason.kind, 'error');
  assert.deepEqual(calls, ['v1/x']);
});

test('a stale member provider falls through instead of failing the combo', async () => {
  write([combo('utama', [ref('s1', 'x'), ref('s2', 'y')])]);
  const { adapter, calls } = adapterFor({
    's1/x': [errorFinish('NO_ADAPTER')],
    's2/y': [delta('halo'), stop()],
  });
  const prepared = await adapter.prepareCall('combo', 'utama');
  assert.deepEqual(await collect(prepared.stream({ provider: 'combo', model: 'utama' })), [delta('halo'), stop()]);
  assert.deepEqual(calls, ['s1/x', 's2/y']);
});

test('a non-retryable failure is not retried', async () => {
  write([combo('utama', [ref('n1', 'x'), ref('n2', 'y')])]);
  const { adapter, calls } = adapterFor({
    'n1/x': [errorFinish('INVALID_REQUEST')],
    'n2/y': [delta('halo'), stop()],
  });
  const prepared = await adapter.prepareCall('combo', 'utama');
  const out = await collect(prepared.stream({ provider: 'combo', model: 'utama' }));
  assert.equal(out.at(-1).reason.failure.code, 'INVALID_REQUEST');
  assert.deepEqual(calls, ['n1/x']);
});

test('a successful member clears the cooldown; a failed one moves to the back', async () => {
  write([combo('utama', [ref('c1', 'x'), ref('c2', 'y')])]);
  const { adapter, calls } = adapterFor({
    'c1/x': [errorFinish('RATE_LIMIT')],
    'c2/y': [delta('halo'), stop()],
  });
  const first = await adapter.prepareCall('combo', 'utama');
  await collect(first.stream({ provider: 'combo', model: 'utama' }));
  const second = await adapter.prepareCall('combo', 'utama');
  await collect(second.stream({ provider: 'combo', model: 'utama' }));
  assert.deepEqual(calls, ['c1/x', 'c2/y', 'c2/y']);
});

test('an empty successful response falls through', async () => {
  write([combo('utama', [ref('m1', 'x'), ref('m2', 'y')])]);
  const { adapter, calls } = adapterFor({
    'm1/x': [stop()],
    'm2/y': [delta('halo'), stop()],
  });
  const prepared = await adapter.prepareCall('combo', 'utama');
  assert.deepEqual(await collect(prepared.stream({ provider: 'combo', model: 'utama' })), [delta('halo'), stop()]);
  assert.deepEqual(calls, ['m1/x', 'm2/y']);
});

test('when every member fails, the last failure is returned', async () => {
  write([combo('utama', [ref('e1', 'x'), ref('e2', 'y')])]);
  const { adapter } = adapterFor({
    'e1/x': [errorFinish('RATE_LIMIT')],
    'e2/y': [errorFinish('TIMEOUT')],
  });
  const prepared = await adapter.prepareCall('combo', 'utama');
  const out = await collect(prepared.stream({ provider: 'combo', model: 'utama' }));
  assert.equal(out.at(-1).reason.failure.code, 'TIMEOUT');
});

test('the combo context window is the smallest member window', async () => {
  write([combo('utama', [ref('w1', 'x'), ref('w2', 'y')])]);
  const { adapter } = adapterFor({}, { contexts: { 'w1/x': 100000, 'w2/y': 32000 } });
  const info = await adapter.resolveModel('combo', 'utama');
  assert.deepEqual(info.context, { contextWindow: 32000 });
});

test('a missing combo is a clear error', async () => {
  write([]);
  const { adapter } = adapterFor({});
  await assert.rejects(() => adapter.prepareCall('combo', 'hilang'), /not configured/);
});

test('route reads and replaces the document, with revision conflicts', async () => {
  write([]);
  let fixture;
  const send = (res, status, body) => { fixture = { status, body }; };
  const routes = createComboRoutes({
    readBody: async (req) => {
      const body = await req.body;
      return Buffer.from(typeof body === 'string' ? body : JSON.stringify(body));
    },
    send,
  });

  const get = await routes.handle({ method: 'GET', headers: {} }, {}, COMBO_ROUTE);
  assert.equal(get, true);
  assert.equal(fixture.status, 200);
  assert.deepEqual(fixture.body.combos, []);

  const next = { revision: fixture.body.revision, combos: [combo('utama', [ref('a', 'x')])] };
  const post = await routes.handle({
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: next,
  }, {}, COMBO_ROUTE);
  assert.equal(post, true);
  assert.equal(fixture.status, 200);
  assert.equal(fixture.body.revision, 1);
  assert.equal(fixture.body.combos[0].name, 'utama');

  const stale = await routes.handle({
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: next,
  }, {}, COMBO_ROUTE);
  assert.equal(stale, true);
  assert.equal(fixture.status, 409);
  assert.equal(fixture.body.error.code, 'conflict');

  const missing = await routes.handle({ method: 'GET', headers: {} }, {}, '/nope');
  assert.equal(missing, false);
});

test('route rejects a wrong media type and broken JSON', async () => {
  let fixture;
  const routes = createComboRoutes({
    readBody: async (req) => Buffer.from(await req.body),
    send: (res, status, body) => { fixture = { status, body }; },
  });
  await routes.handle({ method: 'POST', headers: { 'content-type': 'text/plain' }, resume() {} }, {}, COMBO_ROUTE);
  assert.equal(fixture.status, 415);
  await routes.handle({ method: 'POST', headers: { 'content-type': 'application/json' }, body: '{' }, {}, COMBO_ROUTE);
  assert.equal(fixture.status, 400);
});
