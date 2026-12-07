// GitHub: the account pull requests are read with, and the switch that hands it
// to the local engine's git and gh. The token only leaves secure storage through
// the runtime channel; this page never shows or keeps it.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../state/android_features.dart';
import '../../state/github_engine_auth.dart';
import '../../state/pull_request/pull_request_state.dart';
import '../../state/settings_state.dart';
import '../../state/workshop_account_state.dart';
import '../common/brief_notice.dart';
import '../shell/page_frame.dart';
import '../theme/app_icons.dart';
import '../workshop/workshop_sign_in.dart';
import 'settings_widgets.dart';

class GitHubPage extends ConsumerWidget {
  const GitHubPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final account = ref.watch(pullRequestAccountProvider);
    final enabled = ref.watch(settingsProvider.select((s) => s.githubEngineAccess));
    final engine = ref.watch(githubEngineSyncProvider);
    final signedIn = account.phase == WorkshopAccountPhase.signedIn;
    final android = ref.watch(operatingSystemProvider) == 'android';
    final login = account.login;

    Future<void> signIn() => showGitHubSignInSheet(
      context,
      account: pullRequestAccountProvider,
      title: l10n.githubSignInTitle,
      lead: l10n.githubSignInLead,
    );

    Future<void> checkEngine() async {
      await ref.read(githubEngineSyncProvider.notifier).check();
      if (!context.mounted) return;
      final ready = ref.read(githubEngineSyncProvider).phase == GitHubEnginePhase.ready;
      showBriefNotice(context, ready ? l10n.githubEngineCheckReady : l10n.githubEngineCheckMissing);
    }

    // What the engine holds, not what the switch asks for: a failed hand-off says so.
    final String agentSubtitle;
    if (!signedIn) {
      agentSubtitle = l10n.githubAgentSignInFirst;
    } else if (!enabled) {
      agentSubtitle = l10n.githubAgentHint;
    } else if (engine.phase == GitHubEnginePhase.ready) {
      agentSubtitle = l10n.githubEngineReady.replaceAll('{login}', engine.login ?? login ?? '');
    } else if (engine.phase == GitHubEnginePhase.failed) {
      agentSubtitle = l10n.githubEngineFailed;
    } else {
      agentSubtitle = l10n.githubEnginePending;
    }

    return AppPage.list(
      title: l10n.githubTitle,
      children: [
        SettingsSection(
          title: l10n.githubAccountSection,
          children: [
            SettingsTile(
              icon: AppIcons.link,
              spot: Spots.githubAccount,
              subtitle: signedIn && login != null ? '@$login' : l10n.githubSignInHint,
              onTap: signedIn ? null : () => unawaited(signIn()),
              trailing: TextButton(
                onPressed: signedIn
                    ? () async {
                        await ref.read(settingsProvider.notifier).setGithubEngineAccess(false);
                        await ref.read(pullRequestAccountProvider.notifier).signOut();
                      }
                    : () => unawaited(signIn()),
                child: Text(signedIn ? l10n.githubSignOut : l10n.githubSignIn),
              ),
            ),
          ],
        ),
        if (android)
          SettingsSection(
            title: l10n.githubAgentSection,
            footer: Text(enabled ? '${l10n.githubAgentFooter}\n${l10n.githubAgentRestartHint}' : l10n.githubAgentFooter),
            children: [
              SettingsSwitchTile(
                icon: AppIcons.link,
                spot: Spots.githubAgent,
                subtitle: agentSubtitle,
                value: enabled && signedIn,
                onChanged: signedIn
                    ? (value) => unawaited(ref.read(settingsProvider.notifier).setGithubEngineAccess(value))
                    : null,
              ),
              if (signedIn && enabled)
                SettingsTile(
                  icon: AppIcons.refresh,
                  title: l10n.githubEngineCheck,
                  subtitle: l10n.githubEngineCheckHint,
                  onTap: () => unawaited(checkEngine()),
                ),
            ],
          ),
      ],
    );
  }
}
