// User-defined provider presets stored in SharedPreferences.
import 'dart:convert';

import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n.dart';

const _prefsKey = 'userProviderPresets.v1';

/// A user-defined provider preset.
class UserProviderPreset {
  const UserProviderPreset({
    required this.id,
    required this.name,
    required this.baseUrl,
    required this.api,
  });

  factory UserProviderPreset.fromJson(Map<String, Object?> json) {
    final apiStr = json['api'] as String? ?? 'openaiCompletions';
    final api = ProviderApi.values.byName(apiStr);
    return UserProviderPreset(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      baseUrl: json['baseUrl'] as String? ?? '',
      api: api,
    );
  }

  final String id;
  final String name;
  final String baseUrl;
  final ProviderApi api;

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'baseUrl': baseUrl,
    'api': api.name,
  };
}

/// Notifier for user provider presets.
class UserProviderPresetsNotifier extends Notifier<List<UserProviderPreset>> {
  @override
  List<UserProviderPreset> build() {
    // Synchronous initial load; async load happens in _load().
    return [];
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_prefsKey);
    if (json == null) return;
    try {
      final list = (jsonDecode(json) as List)
          .whereType<Map<String, Object?>>()
          .map(UserProviderPreset.fromJson)
          .toList();
      state = list;
    } catch (_) {
      // Ignore corrupt data.
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, jsonEncode([for (final p in state) p.toJson()]));
  }

  /// Adds or updates a preset. If a preset with the same name exists, it is replaced.
  Future<void> addOrUpdate(String name, String baseUrl, ProviderApi api) async {
    final normalizedName = name.trim();
    if (normalizedName.isEmpty) return;
    final existingIndex = state.indexWhere((p) => p.name.toLowerCase() == normalizedName.toLowerCase());
    final preset = UserProviderPreset(
      id: existingIndex >= 0 ? state[existingIndex].id : 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: normalizedName,
      baseUrl: baseUrl,
      api: api,
    );
    if (existingIndex >= 0) {
      state = [...state]..[existingIndex] = preset;
    } else {
      state = [...state, preset];
    }
    await _save();
  }

  /// Removes a preset by ID.
  Future<void> remove(String id) async {
    state = state.where((p) => p.id != id).toList();
    await _save();
  }

  /// Clears all user presets.
  Future<void> clear() async {
    state = [];
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
  }
}

/// Provider for user provider presets.
final userProviderPresetsProvider = NotifierProvider<UserProviderPresetsNotifier, List<UserProviderPreset>>(
  UserProviderPresetsNotifier.new,
);

/// Initializes the user presets on app start.
final userProviderPresetsInitProvider = FutureProvider<void>((ref) async {
  await ref.read(userProviderPresetsProvider.notifier)._load();
});