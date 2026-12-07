import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../runtime/runtime_bridge.dart';
import '../runtime/runtime_state.dart';
import 'android_features.dart';
import 'pull_request/pull_request_state.dart';
import 'settings_state.dart';
import 'workshop_account_state.dart';

/// What the local engine has right now.
enum GitHubEnginePhase {
  /// Nothing to hand over: no account, or agent access is off.
  off,

  /// Written this session; [GitHubEngineStatus.login] is the account the engine has.
  ready,

  /// The hand-off failed; [GitHubEngineStatus.login] is null.
  failed,
}

class GitHubEngineStatus {
  const GitHubEngineStatus({required this.phase, this.login});

  final GitHubEnginePhase phase;
  final String? login;

  static const off = GitHubEngineStatus(phase: GitHubEnginePhase.off);
  static const failed = GitHubEngineStatus(phase: GitHubEnginePhase.failed);
}

/// Hands the signed-in GitHub account to the local engine, and takes it back when
/// the person signs out or turns agent access off.
///
/// The token crosses the platform channel in memory; the native side writes
/// `~/.config/gh/hosts.yml`, `~/.git-credentials` and a managed `.gitconfig`
/// block inside the app-private rootfs. Before the runtime is installed the
/// native call returns false, so a later status change retries. [state] is what
/// the engine actually holds, so the GitHub page can tell the truth instead of
/// showing a switch that may have failed silently.
final githubEngineSyncProvider = NotifierProvider<GitHubEngineSync, GitHubEngineStatus>(GitHubEngineSync.new);

class GitHubEngineSync extends Notifier<GitHubEngineStatus> {
  static const _channel = MethodChannel('dsh/runtime');

  /// The last signature the native side accepted, so nothing is written twice.
  String? _written;

  @override
  GitHubEngineStatus build() {
    // The credentials go into the Android rootfs; other hosts have no such channel.
    if (ref.read(operatingSystemProvider) != 'android') return GitHubEngineStatus.off;
    ref.listen(settingsProvider.select((s) => s.githubEngineAccess), (_, _) => unawaited(_sync()));
    ref.listen(pullRequestAccountProvider, (_, _) => unawaited(_sync()));
    ref.listen(localRuntimeProvider.select((s) => s.status.phase), (_, next) {
      // A reinstall replaces the rootfs; the files we wrote are gone with it.
      if (next == RuntimePhase.installing) _written = null;
      unawaited(_sync());
    });
    // The first read happens during build, where state cannot change yet.
    Future.microtask(_sync);
    return GitHubEngineStatus.off;
  }

  /// Asks the native side what the engine has, without writing anything.
  Future<void> check() async {
    if (ref.read(operatingSystemProvider) != 'android') return;
    final settings = ref.read(settingsProvider);
    final account = ref.read(pullRequestAccountProvider);
    if (!settings.loaded || account.phase == WorkshopAccountPhase.restoring) return;
    if (!settings.githubEngineAccess || account.phase != WorkshopAccountPhase.signedIn) {
      _set(GitHubEngineStatus.off);
      return;
    }
    final held = await _held();
    // A file the engine no longer has means the next sync should write again.
    if (held == null) _written = null;
    _set(held == null ? GitHubEngineStatus.failed : GitHubEngineStatus(phase: GitHubEnginePhase.ready, login: held));
  }

  Future<void> _sync() async {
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
    if (signature == _written) return;
    if (!on) {
      // Clear first: the engine's login is only claimed once the files are gone.
      final ok = await _invoke('githubClear');
      if (ok != true) {
        _set(GitHubEngineStatus.failed);
        return;
      }
      _written = signature;
      _set(GitHubEngineStatus.off);
      return;
    }
    final ok = await _invoke('githubConfigure', {'token': token, 'login': login, 'id': id});
    if (ok != true) {
      _set(GitHubEngineStatus.failed);
      return;
    }
    _written = signature;
    _set(GitHubEngineStatus(phase: GitHubEnginePhase.ready, login: login));
  }

  void _set(GitHubEngineStatus next) {
    if (ref.mounted) state = next;
  }

  /// The login the engine holds, or null when its files are gone or incomplete.
  Future<String?> _held() async {
    final held = await _invoke('githubStatus');
    if (held is! Map) return null;
    if (held['configured'] != true || held['complete'] != true) return null;
    return held['login'] as String?;
  }

  /// Runs one native call; null when the call failed or the channel is absent.
  Future<Object?> _invoke(String method, [Map<String, Object?>? arguments]) async {
    try {
      return await _channel.invokeMethod<Object?>(method, arguments);
    } on MissingPluginException {
      // HarmonyOS and iOS have no local Android runtime channel.
      return null;
    } on PlatformException {
      // The input was rejected; retrying the same values cannot help.
      return null;
    }
  }
}
