// GitHub: the account pull requests are read with, and the switch that hands it
// to the local engine's git and gh. The token only leaves secure storage through
// the runtime channel; this page never shows or keeps it.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../state/android_features.dart';
import '../../state/pull_request/pull_request_state.dart';
import '../../state/settings_state.dart';
import '../../state/workshop_account_state.dart';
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
    final signedIn = account.phase == WorkshopAccountPhase.signedIn;
    final android = ref.watch(operatingSystemProvider) == 'android';
    final login = account.login;

    Future<void> signIn() => showGitHubSignInSheet(
      context,
      account: pullRequestAccountProvider,
      title: l10n.githubSignInTitle,
      lead: l10n.githubSignInLead,
    );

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
            footer: Text(l10n.githubAgentFooter),
            children: [
              SettingsSwitchTile(
                icon: AppIcons.link,
                spot: Spots.githubAgent,
                subtitle: signedIn ? l10n.githubAgentHint : l10n.githubAgentSignInFirst,
                value: enabled && signedIn,
                onChanged: signedIn
                    ? (value) => unawaited(ref.read(settingsProvider.notifier).setGithubEngineAccess(value))
                    : null,
              ),
            ],
          ),
      ],
    );
  }
}
