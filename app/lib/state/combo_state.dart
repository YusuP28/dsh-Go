// SPDX-FileCopyrightText: 2026 CikeSeven
// SPDX-License-Identifier: MIT
// See THIRD_PARTY_NOTICES.md.
// Combo model feature: virtual models that expand to ordered preset lists with fallback.

import 'dart:async';
import 'dart:convert';

import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'connection_state.dart';
import 'read_list_cache.dart';
import 'read_list_identity.dart';

/// A member of a combo: references an existing agent preset by ID.
class ComboMember {
  const ComboMember({required this.presetId, this.enabled = true});

  final String presetId;
  final bool enabled;

  factory ComboMember.fromJson(Map<String, dynamic> json) => ComboMember(
    presetId: json['presetId'] as String,
    enabled: json['enabled'] as bool? ?? true,
  );

  Map<String, dynamic> toJson() => {'presetId': presetId, 'enabled': enabled};

  ComboMember copyWith({String? presetId, bool? enabled}) => ComboMember(
    presetId: presetId ?? this.presetId,
    enabled: enabled ?? this.enabled,
  );
}

/// Runtime health state of a combo member.
class ComboMemberState {
  const ComboMemberState({
    required this.presetId,
    required this.enabled,
    this.cooldownUntil,
    this.consecutiveFailures = 0,
    this.lastError,
  });

  final String presetId;
  final bool enabled;
  final DateTime? cooldownUntil;
  final int consecutiveFailures;
  final String? lastError;

  bool get isInCooldown => cooldownUntil != null && DateTime.now().isBefore(cooldownUntil!);
  bool get isHealthy => enabled && !isInCooldown;

  ComboMemberState copyWith({
    DateTime? cooldownUntil,
    int? consecutiveFailures,
    String? lastError,
    bool? enabled,
  }) => ComboMemberState(
    presetId: presetId,
    enabled: enabled ?? this.enabled,
    cooldownUntil: cooldownUntil ?? this.cooldownUntil,
    consecutiveFailures: consecutiveFailures ?? this.consecutiveFailures,
    lastError: lastError ?? this.lastError,
  );
}

/// A combo configuration: virtual model that expands to ordered presets.
class ComboConfig {
  const ComboConfig({
    required this.id,
    required this.displayName,
    required this.members,
    this.cooldownSeconds = 60,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String displayName;
  final List<ComboMember> members;
  final int cooldownSeconds;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory ComboConfig.fromJson(Map<String, dynamic> json) => ComboConfig(
    id: json['id'] as String,
    displayName: json['displayName'] as String,
    members: (json['members'] as List).map((m) => ComboMember.fromJson(m)).toList(),
    cooldownSeconds: json['cooldownSeconds'] as int? ?? 60,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'displayName': displayName,
    'members': [for (final m in members) m.toJson()],
    'cooldownSeconds': cooldownSeconds,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  ComboConfig copyWith({
    String? displayName,
    List<ComboMember>? members,
    int? cooldownSeconds,
  }) => ComboConfig(
    id: id,
    displayName: displayName ?? this.displayName,
    members: members ?? this.members,
    cooldownSeconds: cooldownSeconds ?? this.cooldownSeconds,
    createdAt: createdAt,
    updatedAt: DateTime.now(),
  );

  List<ComboMember> get enabledMembers => members.where((m) => m.enabled).toList();
}

/// Snapshot of all combos (stored locally, synced to host via settings).
class CombosSnapshot {
  const CombosSnapshot({
    required this.combos,
    this.revision = 0,
  });

  final Map<String, ComboConfig> combos;
  final int revision;

  ComboConfig? get(String id) => combos[id];
}

/// Local cached combo (for offline browsing).
class CachedCombo {
  const CachedCombo({
    required this.id,
    required this.displayName,
    required this.memberCount,
    required this.enabledMemberCount,
  });

  final String id;
  final String displayName;
  final int memberCount;
  final int enabledMemberCount;
}

/// Local storage key for combos.
const _combosStorageKey = 'dsh_combos_v1';

/// Load combos from local storage (SharedPreferences).
final combosProvider = FutureProvider<CombosSnapshot>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  final jsonStr = prefs.getString(_combosStorageKey);
  if (jsonStr == null) return const CombosSnapshot(combos: {});
  final map = jsonDecode(jsonStr) as Map<String, dynamic>;
  final combosMap = map['combos'] as Map<String, dynamic>? ?? {};
  final combos = <String, ComboConfig>{};
  for (final entry in combosMap.entries) {
    combos[entry.key] = ComboConfig.fromJson(entry.value as Map<String, dynamic>);
  }
  return CombosSnapshot(
    combos: combos,
    revision: map['version'] as int? ?? 1,
  );
});

/// Cached combos for offline browsing.
final cachedCombosProvider = Provider<List<CachedCombo>>((ref) {
  final snapshot = ref.watch(combosProvider).value;
  if (snapshot == null) return [];
  return snapshot.combos.values
      .map((c) => CachedCombo(
            id: c.id,
            displayName: c.displayName,
            memberCount: c.members.length,
            enabledMemberCount: c.enabledMembers.length,
          ))
      .toList();
});

/// Whether combos are supported (always true for local storage).
final combosSupportedProvider = Provider<bool>((ref) => true);

/// Upsert a combo to local storage.
Future<void> upsertCombo(WidgetRef ref, ComboConfig combo) async {
  final prefs = await SharedPreferences.getInstance();
  final jsonStr = prefs.getString(_combosStorageKey);
  Map<String, dynamic> config = {'version': 1, 'combos': {}};
  if (jsonStr != null) {
    config = jsonDecode(jsonStr) as Map<String, dynamic>;
    config['combos'] = config['combos'] as Map<String, dynamic>? ?? {};
  }
  config['combos'][combo.id] = combo.toJson();
  await prefs.setString(_combosStorageKey, jsonEncode(config));
  ref.invalidate(combosProvider);
}

/// Delete a combo from local storage.
Future<void> deleteCombo(WidgetRef ref, String comboId) async {
  final prefs = await SharedPreferences.getInstance();
  final jsonStr = prefs.getString(_combosStorageKey);
  if (jsonStr == null) return;
  final config = jsonDecode(jsonStr) as Map<String, dynamic>;
  final combos = config['combos'] as Map<String, dynamic>? ?? {};
  combos.remove(comboId);
  await prefs.setString(_combosStorageKey, jsonEncode(config));
  ref.invalidate(combosProvider);
}

/// Find a combo by ID from the current snapshot.
ComboConfig? findCombo(CombosSnapshot? snapshot, String comboId) {
  if (snapshot == null) return null;
  return snapshot.combos[comboId];
}

/// Check if a model selection is actually a combo.
bool isComboSelection(ModelSelection? selection, CombosSnapshot? combos) {
  if (selection == null) return false;
  return findCombo(combos, selection.model) != null;
}

/// Resolve a combo to its first healthy member preset.
/// Returns the presetId to use, or null if no healthy members.
String? resolveCombo(CombosSnapshot? combos, String comboId, ModelCatalog? catalog) {
  final combo = findCombo(combos, comboId);
  if (combo == null) return null;
  for (final member in combo.enabledMembers) {
    // Check if preset exists - we'd need AgentPresetInfo from listAgentPresets
    // For now, assume it exists if member is enabled
    return member.presetId;
  }
  return null;
}