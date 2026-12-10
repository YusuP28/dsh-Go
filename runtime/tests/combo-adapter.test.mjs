// Model combos: the JSON store, the provider adapter's fallback/cooldown rules,
// and the bridge route. No engine packages: `ctx.llm` is a two-method fake.
//   node --test runtime/tests/combo-adapter.test.mjs
import assert from 'node:assert/strict';
import { mkdtempSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { after, test } from 'node:test';
import { apply } from '../bridge/dsh-go-bridge/lib/combo.js';
import { COMBO_ROUTE, COMBO_TEST_ROUTE, createComboRoutes } from '../bridge/dsh-go-bridge/lib/combo-http.js';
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

const combo = (name, models, cooldownSeconds = 60, strategy = 'fallback') => ({ name, cooldownSeconds, models, strategy });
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
    { ...emptyStore(), combos: [combo('x', [ref('a', 'x')]), combo('x', [ref('b', 'y')])] },
    { ...emptyStore(), combos: [{ name: 'x', mode: 'parallel', models: [ref('a', 'x')] }] },
  ];
  for (const value of bad) assert.throws(() => normalizeStore(value), ComboStoreError);
  assert.throws(() => normalizeStore({ v: 2, combos: [] }), ComboStoreError);
  assert.throws(() => normalizeStore({ ...emptyStore(), combos: [combo('x', [ref('a', 'x')], 1.5)] }), ComboStoreError);
});

test('a combo takes any number of members and clamps the cooldown to 5-60', () => {
  const models = Array.from({ length: 40 }, (_, i) => ref('p', `m${i}`));
  const many = normalizeStore({ ...emptyStore(), combos: [combo('banyak', models, 10)] });
  assert.equal(findCombo(many, 'banyak').models.length, 40);
  assert.equal(findCombo(many, 'banyak').cooldownSeconds, 10);
  assert.equal(normalizeStore({ ...emptyStore(), combos: [combo('rendah', [ref('a', 'x')], 0)] }).combos[0].cooldownSeconds, 5);
  assert.equal(normalizeStore({ ...emptyStore(), combos: [combo('tinggi', [ref('a', 'x')], 900)] }).combos[0].cooldownSeconds, 60);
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

test('a caller abort stops the combo without calling any member', async () => {
  write([combo('utama', [ref('a1', 'x'), ref('a2', 'y')])]);
  const { adapter, calls } = adapterFor({
    'a1/x': [errorFinish('ABORTED')],
    'a2/y': [delta('halo'), stop()],
  });
  const controller = new AbortController();
  controller.abort();
  const prepared = await adapter.prepareCall('combo', 'utama');
  const out = await collect(prepared.stream({ provider: 'combo', model: 'utama', signal: controller.signal }));
  assert.equal(out.at(-1).reason.kind, 'aborted');
  assert.deepEqual(calls, []);
});

test('a member watchdog abort falls through to the next member', async () => {
  write([combo('utama', [ref('w1', 'x'), ref('w2', 'y')])]);
  const { adapter, calls } = adapterFor({
    'w1/x': [errorFinish('ABORTED')],
    'w2/y': [delta('halo'), stop()],
  });
  const prepared = await adapter.prepareCall('combo', 'utama');
  assert.deepEqual(await collect(prepared.stream({ provider: 'combo', model: 'utama' })), [delta('halo'), stop()]);
  assert.deepEqual(calls, ['w1/x', 'w2/y']);
});

test('an unknown failure code falls through to the next member', async () => {
  write([combo('utama', [ref('u1', 'x'), ref('u2', 'y')])]);
  const { adapter, calls } = adapterFor({
    'u1/x': [errorFinish('PROVIDER_ERROR')],
    'u2/y': [delta('halo'), stop()],
  });
  const prepared = await adapter.prepareCall('combo', 'utama');
  assert.deepEqual(await collect(prepared.stream({ provider: 'combo', model: 'utama' })), [delta('halo'), stop()]);
  assert.deepEqual(calls, ['u1/x', 'u2/y']);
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

test('test route returns 404 for missing combo', async () => {
  let fixture;
  const routes = createComboRoutes({
    readBody: async (req) => Buffer.from(typeof req.body === 'string' ? req.body : JSON.stringify(req.body)),
    send: (res, status, body) => { fixture = { status, body }; },
    llm: { prepareCompanionAuxiliaryCall: async () => { throw new Error('should not be called'); } },
  });
  await routes.handle({
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: { name: 'nonexistent' },
  }, {}, COMBO_TEST_ROUTE);
  assert.equal(fixture.status, 404);
  assert.equal(fixture.body.error.code, 'combo-not-found');
});

test('test route returns 503 when llm unavailable', async () => {
  let fixture;
  const routes = createComboRoutes({
    readBody: async (req) => Buffer.from(typeof req.body === 'string' ? req.body : JSON.stringify(req.body)),
    send: (res, status, body) => { fixture = { status, body }; },
    llm: null,
  });
  await routes.handle({
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: { name: 'any' },
  }, {}, COMBO_TEST_ROUTE);
  assert.equal(fixture.status, 503);
  assert.equal(fixture.body.error.code, 'combo-test-unavailable');
});

test('store normalizes strategy and accepts all strategies', async () => {
  write([{ name: 's1', strategy: 'round-robin', cooldownSeconds: 30, models: [ref('a', 'b')] }]);
  const store = readStore();
  assert.equal(store.combos[0].strategy, 'round-robin');
  assert.equal(store.combos[0].cooldownSeconds, 30);
  
  write([{ name: 's2', strategy: 'random', cooldownSeconds: 45, models: [ref('a', 'b')] }]);
  const store2 = readStore();
  assert.equal(store2.combos[0].strategy, 'random');
  
  write([{ name: 's3', strategy: 'fastest', cooldownSeconds: 90, models: [ref('a', 'b')] }]);
  const store3 = readStore();
  assert.equal(store3.combos[0].strategy, 'fastest');
  assert.equal(store3.combos[0].cooldownSeconds, 60);
  
  // default fallback
  write([{ name: 's4', cooldownSeconds: 60, models: [ref('a', 'b')] }]);
  const store4 = readStore();
  assert.equal(store4.combos[0].strategy, 'fallback');
});

test('store rejects invalid strategy', async () => {
  let thrown = false;
  try {
    write([{ name: 'bad', strategy: 'invalid', models: [ref('a', 'b')] }]);
  } catch (e) {
    thrown = true;
    assert.equal(e.status, 400);
    assert.equal(e.code, 'invalid-combos');
  }
  assert.ok(thrown);
});

test('round-robin strategy rotates healthy members', async () => {
  write([combo('rr', [ref('a', '1'), ref('b', '2'), ref('c', '3')], 60, 'round-robin')]);
  const { adapter, calls } = adapterFor({
    'a/1': [delta('x'), stop()],
    'b/2': [delta('y'), stop()],
    'c/3': [delta('z'), stop()],
  });
  const prepared = await adapter.prepareCall('combo', 'rr');
  await collect(prepared.stream({ provider: 'combo', model: 'rr' }));
  await collect(prepared.stream({ provider: 'combo', model: 'rr' }));
  await collect(prepared.stream({ provider: 'combo', model: 'rr' }));
  // First call: a/1, second: b/2, third: c/3
  assert.deepEqual(calls.slice(0, 3), ['a/1', 'b/2', 'c/3']);
});

test('fastest strategy orders by latency, unknown last', async () => {
  write([combo('fast', [ref('slow', '1'), ref('fast', '2')], 60, 'fastest')]);
  const { adapter, calls } = adapterFor({
    'slow/1': [delta('x'), stop()],
    'fast/2': [delta('y'), stop()],
  });
  const prepared = await adapter.prepareCall('combo', 'fast');
  // First call: no latency data, original order
  await collect(prepared.stream({ provider: 'combo', model: 'fast' }));
  assert.deepEqual(calls, ['slow/1']);
  // Second call: slow/1 has latency, fast/2 has none -> slow/1 first (known < unknown)
  await collect(prepared.stream({ provider: 'combo', model: 'fast' }));
  assert.deepEqual(calls, ['slow/1', 'slow/1']);
  // Third call: after fast/2 is tried and gets latency, it should be ordered by latency
  // (this test would need fast/2 to be called first to establish its latency)
});
