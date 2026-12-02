import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../runtime/runtime_bridge.dart';
import '../runtime/runtime_state.dart';
import 'android_features.dart';
import 'pull_request/pull_request_state.dart';
import 'settings_state.dart';
import 'workshop_account_state.dart';

/// Hands the signed-in GitHub account to the local engine, and takes it back when
/// the person signs out or turns agent access off.
///
/// The token crosses the platform channel in memory; the native side writes
/// `~/.config/gh/hosts.yml`, `~/.git-credentials` and a managed `.gitconfig`
/// block inside the app-private rootfs. Before the runtime is installed the
/// native call returns false, so a later status change retries.
final githubEngineSyncProvider = Provider<void>((ref) {
  // The credentials go into the Android rootfs; other hosts have no such channel.
  if (ref.read(operatingSystemProvider) != 'android') return;
  const channel = MethodChannel('dsh/runtime');
  String? written;

  Future<void> sync() async {
    final settings = ref.read(settingsProvider);
    final account = ref.read(pullRequestAccountProvider);
    // At startup both load asynchronously; clearing before they settle would wipe a
    // working setup and then write it back a moment later.
    if (!settings.loaded || account.phase == WorkshopAccountPhase.restoring) return;
    final token = account.credential?.token;
    final login = account.login;
    final id = account.id;
    final on = settings.githubEngineAccess && token != null && login != null && id != null;
    final signature = on ? '$login:$id:${token.hashCode}' : 'off';
    if (signature == written) return;
    try {
      if (!on) {
        final ok = await channel.invokeMethod<bool>('githubClear');
        if (ok != true) return;
      } else {
        final ok = await channel.invokeMethod<bool>('githubConfigure', {'token': token, 'login': login, 'id': id});
        if (ok != true) return;
      }
      written = signature;
    } on MissingPluginException {
      // HarmonyOS and iOS have no local Android runtime channel.
      written = signature;
    } on PlatformException {
      // The input was rejected; retrying the same values cannot help.
      written = signature;
    }
  }

  ref.listen(settingsProvider.select((s) => s.githubEngineAccess), (_, _) => unawaited(sync()), fireImmediately: true);
  ref.listen(pullRequestAccountProvider, (_, _) => unawaited(sync()), fireImmediately: true);
  ref.listen(localRuntimeProvider.select((s) => s.status.phase), (_, next) {
    // A reinstall replaces the rootfs; the files we wrote are gone with it.
    if (next == RuntimePhase.installing) written = null;
    unawaited(sync());
  });
});
