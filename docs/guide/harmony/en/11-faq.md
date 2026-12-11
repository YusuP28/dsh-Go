# Troubleshooting

## Messages won't send, or no reply comes

<<<<<<< HEAD
Check the host status at the bottom of the chat list.

- **This phone**: open the engine page and check its status and **Logs**. Not installed, stopped and failed to start are different cases; follow the page. When a start fails, the failure card links to the logs and a diagnostics bundle.
- **Remote host**: the remote hosts page offers a fix for the cause, such as **Reconnect**, **Sign in again** or **Trust again**.
- If no model is set up, **Choose model** offers to enter an API key or add a provider.

Reset and uninstall both delete data on this phone; you rarely need them to fix a problem.
=======
Check the host status at the bottom of the chat list:

- **This phone**: open the engine page to check status and **Logs**; on startup failure, the failure card links straight to logs and diagnostics.
- **Remote host**: the remote host page offers targeted actions such as **Reconnect**, **Sign in again** or **Trust again**.
- If no model is configured, **Choose model** prompts you to enter an API key or add a provider.

Reset and uninstall both erase on-device data; you rarely need them for troubleshooting.
>>>>>>> upstream/main

<!-- nav: commonSettings,phoneEngineDiagnostics -->
`Settings › Diagnostics` · [Open](dshgo://open/diagnostics)

<<<<<<< HEAD
To report a problem, export a diagnostics bundle here. It includes the version, device, bounded engine logs and captured errors, not all system logs or a complete crash history. The app attempts to remove keys and tokens; still inspect the bundle before sharing it.

To let the AI look into it, tap **Let the AI read diagnostics**. The app writes a bounded snapshot for the local engine, then ask the AI to "check the diagnostics". The bundled `dsh-go-support` skill walks the symptoms and drafts an issue you can paste.

### Crashes and automatic failure analysis

The app keeps bounded local records of error categories and voice stages, and the next time it opens it reads the crash and freeze events the system recorded for this app, keeping the latest 8. Exception bodies, recordings and chat content aren't kept, and these aren't complete crash stacks. No record doesn't prove there was no failure.

**Automatic failure analysis** is off by default, and turning it on explains what is sent and to whom: after a failure, only while the app is in the foreground and connected to the working local engine, redacted versions, device and system facts, error categories, voice stages and exit events go to the model provider configured on that engine. Model charges may apply. Chat bodies, recordings, credentials and raw logs aren't sent. After an app crash, analysis waits until the app is reopened and connected. It runs in a separate conversation, without switching your current chat or performing repairs; tap **View latest analysis conversation** to read it. Turning it off, switching to a remote host or going to the background stops new requests; data already sent can't be retracted.

### The keyboard covers the input

After reproducing it, tap **Export recent keyboard geometry** under **This app's keyboard geometry**. It takes only the last 120 seconds of keyboard show/hide, height and avoid-area records for this app's main window (at most 64), with no typed text, and doesn't read system input-method logs. No records don't prove the keyboard is fine. Share the result with the AI or attach it to your report along with a diagnostics bundle.
=======
Export a diagnostics bundle when reporting bugs (version, device, bounded engine logs and captured errors; not full system logs or complete crash stacks. The app strips keys and tokens, but inspect the file before sharing). Or tap **Let the AI read diagnostics** so the bundled `dsh-go-support` skill inspects a bounded snapshot and drafts an issue.

### Crashes and automatic failure analysis

- Local records: keeps bounded error categories and voice stages, and reads up to the latest 8 system-recorded crash/freeze events on next launch, never exception bodies, recordings, chat text or full crash stacks.
- **Automatic failure analysis** (off by default): when enabled, and only while foregrounded and connected to the local engine, sends redacted version, device/OS, error category, voice stage and exit events to your local model provider (model charges may apply; chat bodies, recordings, credentials and raw logs are excluded).
- Boundaries: crash analysis waits until the app reopens and connects; it runs in a separate chat without switching your current chat or applying fixes (tap **View latest analysis conversation** to read). Disabling it, switching hosts or backgrounding stops new requests (sent data cannot be retracted).

### The keyboard covers the input

After reproducing the issue, tap **Export recent keyboard geometry** under **This app's keyboard geometry**. It captures only the last 120 seconds of keyboard show/hide, height and avoid-area records for this app's main window (up to 64 entries), with no typed text and no system input-method logs. Share it with the AI or attach it alongside a diagnostics bundle.
>>>>>>> upstream/main

## The engine stops in the background, or notifications don't arrive

<!-- nav: commonSettings,phoneEngineKeepAlive -->
`Settings › Background running` · [Open](dshgo://open/background)

<<<<<<< HEAD
The system may suspend the app soon after it leaves the screen. Background running offers an opt-in long-running task protection switch, off by default. Only while a local task is running and this build has the required system eligibility does the app request continuous execution and report its actual state. Turning it off or ending the task releases protection.

Turning the switch on is not system approval. Missing ordinary permissions, restricted signing eligibility or unsupported system modes are reported with the necessary next step; notification settings cannot grant restricted signing eligibility. The system may refuse, cancel or revoke execution, so tasks may still pause and try to continue when you return. Local engine protection does not use silent audio or location.

Remote connections have separate optional silent audio protection, off by default. It does not start the local engine. When enabled, the app tries to request a continuous audio task in the background and may use more battery. The system can refuse or revoke it; the app checks the connection when you return. The HarmonyOS app does not request location to keep a remote connection alive.

To keep it going, keep the app on screen, or run it on a connected remote host. HarmonyOS has no battery-optimization or lock-in-Recents steps to try.

Alerts need the app running, and none go out while it's suspended; also turn on the alerts you want in the app's **Notifications** and allow DSH Go notifications in system settings. Scheduled tasks on this phone only fire while the app is running too, and won't run on time while it's suspended.

## The engine keeps failing to start

After several unclean exits in a row the engine won't start by itself and waits for you. The cause isn't known: the system may have reclaimed the app, or the app was closed, or the engine hit an error. On the failure card:

- **Restore configuration**: goes back to the plugins and settings of the last good run. A run counts as good after two minutes without stopping; with no such record, or nothing changed since, the button isn't there. It only restores configuration: it doesn't go back to an older engine, and it leaves chats and scheduled tasks alone.
- **Enter Safe mode**: starts with the default configuration that comes with the app, without the plugins you installed. Your chats stay. Once fixed, tap **Return to normal mode**. Web settings changed in Safe mode aren't kept.
- **Retry**: starts again with the configuration as it is.

If the engine has already started since the app opened, restoring and entering or leaving Safe mode reopen the app; the dialog says so. The failure card also links to the logs and a diagnostics bundle. Reset and uninstall both delete data on this phone; you rarely need them to fix a problem.

## The app can chat, but headless reports MISSING_CREDENTIAL

`dsh --profile headless` starts a separate one-shot task. Its default profile disables the interactive credential store, authorization and DeepSeek account services, so it does not automatically use API keys or account sign-ins saved in the app. A working chat in the app does not mean this command has credentials configured.

The default DeepSeek official API route needs `DEEPSEEK_API_KEY`. Supply it in the process environment that launches the command, or set your own API key as `DEEPSEEK_API_KEY=...` in the launch directory's `.env` or `$DSH_HOME/.env`. These are read in order: process environment, launch directory's `.env`, then `$DSH_HOME/.env`. An exported empty variable also shadows the `.env` fallback; unset that empty variable before using a file instead. Keep real keys out of chats, issue reports and source control.

DeepSeek account sign-in and an official API key are different credentials. An account sign-in token cannot be used as `DEEPSEEK_API_KEY`. You can keep using the account in the app, or configure an API key separately for headless.

Adding the app's sign-in patch alone does not enable the services that headless disables by default. Custom profiles and remote hosts may use different configurations; follow the configuration of that host.

## System actions don't work

The top of the system actions page says where things stand:

- **On, waiting for the local engine**: start the local engine.
- **On, works once you're back in DSH Go**: the system doesn't let background apps do these, so come back to DSH Go.
- **On, can't connect right now, retrying**: give it a moment.
- **Not available in this version**: this version doesn't support system actions.
- **You're connected to a remote host**: switch to **This phone**.

If the AI says it isn't supported: seeing the screen, tapping inside other apps, reading the clipboard, finding apps by name and SMS can't be done. Alarms and timers need a version with system reminders. See [System actions](04-phone-control.md).
=======
- Local long-running task protection (off by default): the system may suspend the app soon after it leaves the screen. When on, the app requests continuous execution only while a local task runs and this build has system eligibility, reporting the real status; missing permissions, restricted signing eligibility or unsupported modes show the next step (notification settings cannot grant restricted signing eligibility). The system can still refuse or revoke it; local protection uses neither silent audio nor location.
- Remote silent audio protection (off by default): applies only to remote connections without starting the local engine; requests a background audio task (may increase battery use and can be revoked by the system). HarmonyOS does not request location for remote keep-alive.
- Reliable runs and alerts: keep long tasks on screen or run them on a remote host; HarmonyOS has no battery-optimization or lock-in-Recents settings. Notifications and on-device automations only fire while the app is running; alerts also require enabling them under **Notifications** and in system settings.

## The engine keeps failing to start

After several unclean exits in a row, the engine waits for you instead of auto-starting. The failure card offers:

- **Restore configuration**: rolls back plugins and settings to the last good run (two uninterrupted minutes), leaving the engine version, chats and automations intact; hidden if no good snapshot exists or nothing changed.
- **Enter Safe mode**: starts with bundled defaults and skips installed plugins while keeping chats; fix the issue and tap **Return to normal mode** (Web settings changed in Safe mode aren't saved).
- **Retry**: tries starting again with the current configuration.

If the engine already started during this app session, restoring or entering/leaving Safe mode reopens the app (the dialog notes this). You rarely need reset or uninstall to troubleshoot.

## The app can chat, but headless reports MISSING_CREDENTIAL

`dsh --profile headless` runs a standalone one-shot task without the interactive credential store or DeepSeek account service, so it does not reuse the app's sign-in or saved keys.

- The default DeepSeek API route requires `DEEPSEEK_API_KEY` (checked in order: process env → launch dir `.env` → `$DSH_HOME/.env`; an exported empty variable shadows `.env` and must be unset).
- A DeepSeek account token cannot be used as `DEEPSEEK_API_KEY`; configure an API key separately for headless, and keep real keys out of chats, issue reports and repos.
- Custom profiles and remote hosts follow their own host configuration.

## System actions don't work

The top of the System actions page shows the current state:

- **On, waiting for the local engine**: start the local engine first;
- **On, works once you're back in DSH Go**: background apps aren't allowed to run these, so return to DSH Go;
- **On, can't connect right now, retrying**: wait a moment;
- **Not available in this version**: this build does not include system actions;
- **You're connected to a remote host**: switch to **This phone**.

If the AI reports unsupported: screen reading, tapping inside other apps, reading the clipboard, finding apps by name and SMS are unavailable; alarms and timers require a build with system reminders. See [System actions](04-phone-control.md).
>>>>>>> upstream/main

## The AI says gh, python3 or pip isn't available

<!-- nav: commonSettings,linuxTitle -->
<<<<<<< HEAD
`Settings › Linux environment`

On this phone's HarmonyOS engine these commands need the Linux environment; see [Engine and remote hosts](03-engine-hosts.md#linux-environment). Check the status on that page:

- **Off**: turn on **Turn on Linux**. The first time, wait until it's ready, then ask the AI to try again; while it's getting ready those commands still fail rather than wait for it.
- The page says the local engine isn't running: start the local engine first.
- The page asks you to reopen the app: tap **Reopen app**, or quit and open it again, then turn it on.
- It says the existing Linux data can't be used any more (usually after an app update): tap **Reinstall Linux** on the same page, then turn on **Turn on Linux**. What was installed inside Linux is deleted; see [Engine and remote hosts](03-engine-hosts.md#linux-environment).
- **Failed**, or it couldn't turn on with a code: include that code and a diagnostics bundle when you report the problem.
- The AI says Linux is busy: Linux runs one command at a time, and a plugin's long-running Python service holds it the whole time, so other commands report busy after a short wait. Turn that plugin off or try later.
- Downloads are slow or can't connect: set a proxy under **Network proxy** on the same page.

On a remote host these commands run on that host, whatever this switch says.

## The pet is gone

- Not in chats: if the pet page is set to **None**, choose a pet; if it's hidden for an hour, tap **Show now**.
- Not outside the app: HarmonyOS can't show the pet outside the app; it stays in the app.
=======
`Settings › Linux environment` · [Open](dshgo://open/linux)

On HarmonyOS's local engine, these commands rely on the Linux environment (see [Engine and remote hosts](03-engine-hosts.md#linux-environment)). Check the page status:

- **Off**: turn on **Turn on Linux** and wait until first-time setup finishes before retrying (commands fail immediately rather than queuing during setup).
- Engine not running: start the local engine first; if asked to reopen the app, tap **Reopen app** or restart manually, then turn Linux on.
- Existing Linux data incompatible (often after an app update): tap **Reinstall Linux** (clears packages inside Linux, keeps workspace files), then turn on **Turn on Linux**.
- **Failed** or an error code: include the code and a diagnostics bundle when reporting.
- Linux busy: only one command runs at a time; a plugin's persistent Python service occupies it, so disable that plugin or try later.
- Slow or failing downloads: configure **Network proxy** on the same page.

When connected to a remote host, these commands run on that host regardless of this switch.

## The pet is gone

- Not in chats: if set to **None**, pick a pet again; if hidden for an hour, tap **Show now**.
- Not outside the app: HarmonyOS does not support floating pets outside the app; pets stay inside the app.
>>>>>>> upstream/main

See [Pets](06-pets.md).

## A plugin is installed but doesn't show up

<<<<<<< HEAD
Check that the plugin is enabled, and restart the engine if asked. A plugin's native UI needs the dsh-go bridge on the host: this phone's engine has it built in, remote hosts usually don't. A display place may also be turned off in the plugin's details. Plugin panels without a native UI appear in the Plugins group of All features, opening in the app or as Web entries. See [Plugins](08-plugins.md).
=======
Ensure the plugin is enabled and restart the engine if prompted. Native UI requires the dsh-go bridge (built into the local engine, usually absent on remote hosts, and not shown over DSH Remote); also check whether a display slot was turned off in the plugin's details. Panels without native UI appear under Plugins in All features; see [Plugins](08-plugins.md).
>>>>>>> upstream/main

## What the app sends

<!-- nav: commonSettings,hubPrivacy,usageStatsTitle -->
`Settings › Privacy and sharing › Send anonymous usage stats` · [Open](dshgo://open/usage-stats)

<<<<<<< HEAD
Usage statistics aren't sent on HarmonyOS for now. The switch is off and locked, and neither the welcome screen nor an upgrade notice offers it.
=======
Usage statistics aren't sent on HarmonyOS for now. The switch stays off and locked, and neither the welcome screen nor upgrade notices offer it.
>>>>>>> upstream/main

## The guide doesn't match what I see

Check the app version under **Version** in Settings and compare it with the version in the [guide index](../README.md). The app is always right.
