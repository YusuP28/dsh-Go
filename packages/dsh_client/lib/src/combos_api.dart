// Model combos through the dsh-go bridge (`GET` / `POST /dsh-go/v1/combos`).
//
// The engine half is a virtual provider (`combo`) backed by
// `$DSH_HOME/combos.json`; this API only reads and replaces that document.
// A write carries the revision it was based on, so a stale editor gets a
// conflict instead of overwriting a newer list from another device.
import 'carrier.dart';
import 'connection.dart';
import 'dsh_go_api.dart';
import 'errors.dart';
import 'json.dart';
import 'models.dart';
import 'session_api.dart';

const dshGoCombosPath = '/dsh-go/v1/combos';

/// The combo document plus the revision a write must match.
class ComboStore {
  const ComboStore({required this.revision, required this.combos});

  final int revision;
  final List<ModelCombo> combos;
}

extension CombosApi on DshClient {
  DshConnection get _comboBridge => (carrier as DshHttpCarrier).connection;

  /// Null only for an old bridge or a non-HTTP carrier. Authentication,
  /// malformed success and network failures are not fallback.
  Future<ComboStore?> readCombos({Duration timeout = const Duration(seconds: 8)}) async {
    if (!canReachDshGo) return null;
    final response = await _comboBridge.get(dshGoCombosPath, timeout: timeout);
    if (response.statusCode == 404) {
      final code = _comboCode(response);
      if (code == null || code == 'route-not-found') return null;
    }
    return _comboStore(response);
  }

  /// Replace the whole list. Throws [DshRemoteException] `conflict` when the
  /// host has a newer revision; the caller should re-read and retry.
  Future<ComboStore> writeCombos(ComboStore store, {Duration timeout = const Duration(seconds: 8)}) async {
    if (!canReachDshGo) throw const DshProtocolException('Model combos need an HTTP bridge');
    final response = await _comboBridge.postJson(dshGoCombosPath, {
      'revision': store.revision,
      'combos': [for (final combo in store.combos) combo.toJson()],
    }, timeout: timeout);
    return _comboStore(response);
  }

  ComboStore _comboStore(DshHttpResponse response) {
    if (response.statusCode != 200) {
      final error = asMap(asMap(tryDecodeJson(response.text))?['error']);
      throw DshRemoteException(
        asString(error?['code']) ?? 'combos/http-${response.statusCode}',
        asString(error?['message']) ?? '$dshGoCombosPath: HTTP ${response.statusCode}',
        {'route': dshGoCombosPath, 'status': response.statusCode},
      );
    }
    final map = asMap(tryDecodeJson(response.text));
    if (map == null || map['v'] != 1) throw const DshProtocolException('Combos: unsupported document');
    final revision = asInt(map['revision']);
    if (revision == null || revision < 0) throw const DshProtocolException('Combos: no revision');
    final raw = asListOrEmpty(map['combos']);
    final combos = <ModelCombo>[];
    for (final item in raw) {
      final combo = ModelCombo.fromJson(item);
      if (combo == null) throw const DshProtocolException('Combos: invalid entry');
      combos.add(combo);
    }
    return ComboStore(revision: revision, combos: combos);
  }
}

String? _comboCode(DshHttpResponse response) =>
    asString(asMap(asMap(tryDecodeJson(response.text))?['error'])?['code']);
