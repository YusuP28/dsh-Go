// Model combos: the JSON document the combo adapter reads and the bridge edits.
//
// The file is deliberately plain JSON under $DSH_HOME so a host without a
// settings schema can still own it. Writes are atomic; the revision makes a
// stale editor fail instead of overwriting a newer list.
import {mkdirSync, readFileSync, renameSync, writeFileSync} from 'node:fs';
import {homedir} from 'node:os';
import {dirname, join} from 'node:path';

export const COMBO_PROVIDER = 'combo';
export const COMBO_VERSION = 1;
export const MAX_COMBOS = 50;
export const MAX_MEMBERS = 16;
export const MAX_COMBO_BODY = 64 * 1024;
export const MAX_COOLDOWN_SECONDS = 3600;
export const COMBO_STRATEGIES = new Set(['fallback', 'round-robin', 'random', 'fastest']);

const NAME = /^[\p{L}\p{N}][\p{L}\p{N} _.\-]{0,63}$/u;
const CONTROL = /[\u0000-\u001f\u007f]/;

export class ComboStoreError extends Error {
  constructor(message, status = 500, code = 'store-unavailable') {
    super(message);
    this.status = status;
    this.code = code;
  }
}

/** Where the combo document lives on this host. */
export function comboPath(env = process.env) {
  const home = env.DSH_HOME?.trim() || join(homedir(), '.dsh');
  return join(home, 'combos.json');
}

export function emptyStore() {
  return {v: COMBO_VERSION, revision: 0, combos: []};
}

function text(value, field, max) {
  if (typeof value !== 'string') throw new ComboStoreError(`${field} must be a string`, 400, 'invalid-combos');
  const trimmed = value.trim();
  if (trimmed.length === 0 || trimmed.length > max || CONTROL.test(trimmed)) {
    throw new ComboStoreError(`${field} must be 1-${max} printable characters`, 400, 'invalid-combos');
  }
  return trimmed;
}

function comboName(value) {
  const name = text(value, 'combo name', 64);
  if (!NAME.test(name)) throw new ComboStoreError('combo name may only use letters, numbers, spaces, dot, dash and underscore', 400, 'invalid-combos');
  return name;
}

function member(value, index) {
  if (value === null || typeof value !== 'object' || Array.isArray(value)) {
    throw new ComboStoreError(`models[${index}] must be an object`, 400, 'invalid-combos');
  }
  const provider = text(value.provider, `models[${index}].provider`, 128);
  const model = text(value.model, `models[${index}].model`, 256);
  if (provider === COMBO_PROVIDER) throw new ComboStoreError('a combo cannot contain another combo', 400, 'invalid-combos');
  return {provider, model};
}

function combo(value, index) {
  if (value === null || typeof value !== 'object' || Array.isArray(value)) {
    throw new ComboStoreError(`combos[${index}] must be an object`, 400, 'invalid-combos');
  }
  const name = comboName(value.name);
  if (value.mode !== undefined && value.mode !== 'fallback') {
    throw new ComboStoreError('only fallback mode is supported', 400, 'invalid-combos');
  }
  const strategy = value.strategy === undefined ? 'fallback' : value.strategy;
  if (!COMBO_STRATEGIES.has(strategy)) {
    throw new ComboStoreError(`strategy must be one of ${[...COMBO_STRATEGIES].join(', ')}`, 400, 'invalid-combos');
  }
  const seconds = value.cooldownSeconds === undefined ? 60 : value.cooldownSeconds;
  if (!Number.isInteger(seconds) || seconds < 0 || seconds > MAX_COOLDOWN_SECONDS) {
    throw new ComboStoreError(`cooldownSeconds must be an integer 0-${MAX_COOLDOWN_SECONDS}`, 400, 'invalid-combos');
  }
  if (!Array.isArray(value.models) || value.models.length === 0 || value.models.length > MAX_MEMBERS) {
    throw new ComboStoreError(`a combo needs 1-${MAX_MEMBERS} models`, 400, 'invalid-combos');
  }
  const models = value.models.map(member);
  const seen = new Set();
  for (const entry of models) {
    const key = `${entry.provider}\u0000${entry.model}`;
    if (seen.has(key)) throw new ComboStoreError(`combos[${index}] repeats ${entry.provider}/${entry.model}`, 400, 'invalid-combos');
    seen.add(key);
  }
  return {name, strategy, cooldownSeconds: seconds, models};
}

/**
 * Validate and detach one store document. `revision` is the revision the
 * writer read; it is preserved for the caller to compare, never trusted as a
 * new value.
 */
export function normalizeStore(value, {revision} = {}) {
  if (value === null || typeof value !== 'object' || Array.isArray(value)) {
    throw new ComboStoreError('the combo document must be an object', 400, 'invalid-combos');
  }
  if (value.v !== undefined && value.v !== COMBO_VERSION) {
    throw new ComboStoreError(`unsupported combo document version ${value.v}`, 400, 'invalid-combos');
  }
  if (!Array.isArray(value.combos) || value.combos.length > MAX_COMBOS) {
    throw new ComboStoreError(`combos must be an array of at most ${MAX_COMBOS} entries`, 400, 'invalid-combos');
  }
  const combos = value.combos.map(combo);
  const names = new Set();
  for (const entry of combos) {
    if (names.has(entry.name)) throw new ComboStoreError(`duplicate combo name "${entry.name}"`, 400, 'invalid-combos');
    names.add(entry.name);
  }
  const rev = revision === undefined ? value.revision ?? 0 : revision;
  if (!Number.isInteger(rev) || rev < 0) throw new ComboStoreError('revision must be a non-negative integer', 400, 'invalid-combos');
  return {v: COMBO_VERSION, revision: rev, combos};
}

export function readStore(path = comboPath()) {
  let raw;
  try {
    raw = readFileSync(path, 'utf8');
  } catch (error) {
    if (error?.code === 'ENOENT') return emptyStore();
    throw new ComboStoreError(`cannot read ${path}: ${error?.message ?? error}`, 500, 'store-unavailable');
  }
  let parsed;
  try {
    parsed = JSON.parse(raw);
  } catch (error) {
    throw new ComboStoreError(`cannot parse ${path}: ${error?.message ?? error}`, 500, 'store-unavailable');
  }
  return normalizeStore(parsed);
}

export function writeStore(store, path = comboPath()) {
  const next = normalizeStore(store);
  const tmp = `${path}.${process.pid}.${Date.now()}.tmp`;
  try {
    mkdirSync(dirname(path), {recursive: true, mode: 0o700});
    writeFileSync(tmp, `${JSON.stringify(next, null, 2)}\n`, {mode: 0o600});
    renameSync(tmp, path);
  } catch (error) {
    throw new ComboStoreError(`cannot write ${path}: ${error?.message ?? error}`, 500, 'store-unavailable');
  }
  return next;
}

export function findCombo(store, name) {
  return store.combos.find((entry) => entry.name === name);
}
