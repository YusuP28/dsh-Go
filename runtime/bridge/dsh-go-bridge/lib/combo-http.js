// HTTP half of model combos: read and replace the document the adapter reads.
// A write carries the revision it was based on; a mismatch is a 409 so one
// phone cannot silently overwrite another host's newer list.
import {MAX_COMBO_BODY, normalizeStore, readStore, writeStore} from './combo-store.js';
import {testComboMembers} from './combo-test.js';

export const COMBO_ROUTE = '/dsh-go/v1/combos';
export const COMBO_TEST_ROUTE = `${COMBO_ROUTE}/test`;

export function createComboRoutes({readBody, send, llm}) {
  return {
    async handle(req, res, path) {
      // Test route: POST /dsh-go/v1/combos/test {name}
      if (path === COMBO_TEST_ROUTE) {
        if (req.method !== 'POST') {
          send(res, 405, {error: {code: 'method-not-allowed', message: 'use POST'}});
          return true;
        }
        const service = typeof llm === 'function' ? llm() : llm;
        if (!service) {
          send(res, 503, {error: {code: 'combo-test-unavailable', message: 'llm service not ready'}});
          return true;
        }
        const type = String(req.headers['content-type'] ?? '').split(';', 1)[0].trim().toLowerCase();
        if (type !== 'application/json') {
          req.resume();
          send(res, 415, {error: {code: 'unsupported-media-type', message: 'content-type must be application/json'}});
          return true;
        }
        let body;
        try {
          body = JSON.parse((await readBody(req, MAX_COMBO_BODY)).toString('utf8'));
        } catch (error) {
          sendError(send, res, error);
          return true;
        }
        const name = typeof body?.name === 'string' ? body.name : '';
        if (!name) {
          send(res, 400, {error: {code: 'invalid-combos', message: 'name is required'}});
          return true;
        }
        const store = readStore();
        const combo = store.combos.find((c) => c.name === name);
        if (!combo) {
          send(res, 404, {error: {code: 'combo-not-found', message: `combo "${name}" not found`}});
          return true;
        }
        try {
          const results = await testComboMembers(service, combo.models);
          send(res, 200, {v: 1, name, results});
        } catch (error) {
          sendError(send, res, error);
        }
        return true;
      }

      if (path !== COMBO_ROUTE) return false;

      if (req.method === 'GET' || req.method === 'HEAD') {
        try {
          send(res, 200, readStore());
        } catch (error) {
          sendError(send, res, error);
        }
        return true;
      }

      if (req.method !== 'POST') {
        send(res, 405, {error: {code: 'method-not-allowed', message: 'use GET or POST'}});
        return true;
      }

      const type = String(req.headers['content-type'] ?? '').split(';', 1)[0].trim().toLowerCase();
      if (type !== 'application/json') {
        req.resume();
        send(res, 415, {error: {code: 'unsupported-media-type', message: 'content-type must be application/json'}});
        return true;
      }

      let body;
      try {
        body = JSON.parse((await readBody(req, MAX_COMBO_BODY)).toString('utf8'));
      } catch (error) {
        sendError(send, res, error);
        return true;
      }

      try {
        const current = readStore();
        const next = normalizeStore(body);
        if (next.revision !== current.revision) {
          send(res, 409, {
            error: {
              code: 'conflict',
              message: `revision ${next.revision} is stale; host is at ${current.revision}`,
            },
          });
          return true;
        }
        send(res, 200, writeStore({...next, revision: current.revision + 1}));
      } catch (error) {
        sendError(send, res, error);
      }
      return true;
    },
  };
}

function sendError(send, res, error) {
  const status = typeof error?.status === 'number' ? error.status : 400;
  const code = typeof error?.code === 'string' ? error.code : status === 413 ? 'too-large' : 'invalid-combos';
  send(res, status, {error: {code, message: String(error?.message ?? error)}});
}
