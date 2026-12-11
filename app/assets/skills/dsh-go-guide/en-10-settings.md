# Settings

<<<<<<< HEAD
Tap the gear at the bottom of the chat list to open Settings; touch and hold it to search right away. The round button beside it opens All features, which ends with shortcuts to settings. In Web mode, tap the app logo and choose **App settings**.
=======
Tap the gear at the bottom of the chat list to open Settings; touch and hold it to search right away. The round button beside it opens All features, which ends with shortcuts to common settings. In Web mode, tap the app logo and choose **App settings**.
>>>>>>> upstream/main

<!-- nav: commonSettings -->
`Settings` · [Open](dshgo://open/settings)

<<<<<<< HEAD
Settings come in six groups, by what you want to do: AI, Capabilities, Appearance, General, Hosts, and Help and about. Each row that opens a page shows where it stands on the right.

## Search

Tap **Search settings** at the top and type a name or a common word, in English or Chinese: "dark", "keep alive", "don't ask", "api key". Renamed settings answer to their old names too. A result opens its page with the row marked. With no results, you can hand the question to the AI in a new chat.

## Top card

Shows your DeepSeek account or API key and balance; tap it to open your account. The line at the bottom shows this phone's engine; tap it to open the local engine page. If DSH isn't installed on this phone, you're not signed in and you're using a remote host, the card shows that host and opens the remote hosts page.

## AI

- **Models**: see [Models and providers](02-models.md).
- **Permissions**: how new chats run commands and change files; see Permissions below.
- **Personalization**:
  - **Personal preferences**: instructions for the AI; new chats follow them. Clear and save to remove them.
  - **Visual replies**: on by default; the AI on this phone's engine can answer with charts, comparisons and tappable options. Takes effect after the engine restarts; tap **Restart now** when asked.
  - **Agent presets**: how new chats work by default; you can also create, copy and edit presets. A preset decides which tools a chat can use. Coding presets such as **Standard mode** and **PTC mode** bring `bash`, `run_code` and other Linux tools; a custom persona preset can have no tools at all, so pick the right preset when you start a chat.
  - The first two show only with this phone's engine.

## Capabilities

- **Phone control**: see [Phone control](04-phone-control.md).
- **Web search**: the current host's web search: fill in an API key, or switch to the **New search API**.
- **Plugins**: see [Plugins](08-plugins.md). Some plugins add their own rows below.
- **Images and video**: the current host's generation services, API keys and default models, from the image and video plugin. Pick a provider to add a service, then enter its API key once; image and video services for the same provider and target origin can share that key, with consumers listed in service details. Enter the API root rather than a complete generation endpoint; editing previews the request URL, and changing origin or reusing a key across origins needs confirmation. Saved does not mean authenticated: **Check saved configuration** inspects saved settings only, without checking the key, balance or model permissions over the network. Without the plugin you can **Install on this host**. How to use it: see [Chat](01-chat.md).

## Appearance

**Theme**, **Chat text size** and **Collapse steps when done**: see [Appearance](09-appearance.md). **Pets**: see [Pets](06-pets.md).

## General

- **Interface**: the **Mode** group at the top sets **Open on launch** (Work, Companion or Tavern). Below it, choose whether the app opens to **Native** or **Web**, and DSH Web's options; see [Web mode](05-web.md).
  - **Sounds & haptics**: **Haptic feedback** (a light tap when you press or switch; a finished reply, something waiting for your OK, a question and an error each have their own rhythm: done is light then firm, waiting for your OK is two even knocks, a question's second knock lifts, an error falls three times), **Haptics while replying** (words faintly, a new paragraph a little firmer, code crisper, a tap as each tool starts and returns), **UI sounds** (when you send, when a reply finishes or you stop it, when something waits for your OK, for questions, errors, switches, long presses, press-and-hold confirmations, voice and switching between Work, Companion and Tavern; a short reply finishing in the conversation you're looking at is just one soft note) and **Launch sound** (a short sound with the launch screen), all on by default. Most sounds land on the same beats as their vibration. On Android the sounds and the launch sound follow the media volume, so the volume keys set them while the app is open; on iPhone they follow the ringer volume. None play while the phone is on silent or vibrate. Phones with a linear motor get the motor's own crisp taps; with touch vibration off in the system settings, the app's haptics are usually off too.
- **Language**: **System**, **简体中文** or **English**.
- **Notifications**: turn on **Allow notifications**, then choose **Turn complete**, **Error or stopped**, **Needs approval** and **Questions for you**. Alerts from remote hosts need the app running and the connection online. Sound, banners and the lock screen are set in system settings.
- **Voice**: the **Reading voice** (for reading replies aloud, the companion room and voice calls), how voice input recognizes speech (**Automatic**, **DeepSeek**, **System**, **Voice model** or **Another cloud service**), the voice model download, and for voice calls **Call background**, **Interrupt by speaking**, **Spoken answers**, **Speakerphone by default** and **Keep call in background**. On iPhone, voice input currently uses the system recognizer; local model downloads and live PCM captions are not available yet. Voice calls need a working DeepSeek account, API key or another cloud recognizer to recognize recordings; background calls stay on by default and can be turned off here.
- **Performance**: **Auto**, **Full** or **Light**, plus glass blur, interface motion, fluid motion and **Refresh rate** (Auto / Max / System).
- **Background running**: see [FAQ](11-faq.md). Until it's set up, the row says so on the right.
- **System permissions**: the system permissions each feature uses. [Open](dshgo://open/system-permissions)
- **Privacy and sharing**:
  - **My shared links**: see [Sharing and replay](07-sharing.md).
  - **Share configuration**: select the current host's settings, plugins, skills and personal preferences to share, and share them as a link, QR code or file.
  - **Send anonymous usage stats**: on by default, off anytime; see [FAQ](11-faq.md).
  - **Upload chat logs to DeepSeek**: shown when the current host has it.

## Hosts

- **Local engine** and **Remote host**: see [Engine and remote hosts](03-engine-hosts.md).
- **Engine parameters**: the current host's engine parameters. **Runtime** has **Subagent**, **Agent loop** and **Command execution**; **Plugins** has **Plugin inventory** and plugins' own settings. [Open](dshgo://open/engine-settings)

## Help and about

- **Help**: takes "what can this app do" to a new chat, where the AI answers from this guide. Not shown in Web mode.
- **Community**: chat groups and the forum.
- **Diagnostics**: inspect the environment, export a bundle, or enable **Automatic failure analysis** (off by default); see [FAQ](11-faq.md).
- **About DSH Go**:
  - **Version**: the app version, such as 0.9.2 (10251234), with the build number in parentheses. When there's a new version, this row on the Settings page says **Update available**.
  - **Check for updates**: checks online for the latest release and opens the update window if a new version is available. Read **What’s new**, tap **Update now**, and once the download is verified, tap **Install** and confirm in the system prompt. DSH Go closes to install; your chats and settings stay. If the version changes the runtime, only `/root` stays in the Linux environment: software installed with `apt`, and files in `/usr/local`, `/opt` and similar places, need installing again. To pass on a version, tap **Skip this version**. The first time, you'll need to allow DSH Go to install apps. If the installed app has a different signature (usually a test build), it can't be updated in place: uninstall it first, which erases your chats, Linux environment and settings.
  - **Installation route**: after the full update APK is downloaded and verified, keep normal installation (the default), or explicitly choose Shizuku or local ADB. The latter routes accept only this app, with matching current signers and a higher build number, and require native confirmation for this attempt; Phone control and AI Shell need not be enabled. Shizuku permission is separate from approval to install. Local ADB uses an already-paired identity; the existing Android Shell page can guide pairing. All routes remain subject to system and vendor security policies, do not guarantee skipping a scan, do not support root, and never automatically switch routes or retry after failure. Installation may replace the app process. If the outcome is unknown, read the actual installed state first. End the wait only after checking that no system installation is running; clearing this record does not cancel or retry an installation.
  - **Save the package**: when the system refuses to install at all (Xiaomi and other vendors), the update window can save the package into Downloads/DSH-Go, so you can sign it yourself with MT Manager and install that. A package you signed has a different signature from ours: in-app updates then always report a signature mismatch, and every later version has to be signed and installed by hand. Prefer Shizuku or local ADB where you can; those need no signing.
  - **Check automatically**: on by default; checks on launch or return to the app, at most once in 24 hours after a successful check. Tapping Later only closes the window. A new version opens the update window, unless you're on another page or typing, in which case **Check for updates** shows it. Skipped versions aren't offered again, and nothing downloads or installs on its own.
  - **Star DSH Go on GitHub**: opens the project page, where you can star it or share it with friends.
  - **Open-source licenses**.
=======
Settings are grouped into six areas: AI, Capabilities, Appearance, General, Hosts, and Help and about. Rows that open a page show their current state on the right.

## Search

Tap **Search settings** at the top and type a name or everyday phrase in English or Chinese ("dark", "keep alive", "don't ask", "api key"). Renamed settings match their old names too. Tap a result to jump straight to that row; when nothing matches, you can send the question to the AI in a new chat.

## Top card and Whale Island

The top card shows your DeepSeek account or API key and balance; tap it to open your account ([Open](dshgo://open/account)). The bottom line shows the local engine state and opens its page. If no local runtime is installed, you aren't signed in, and a remote host is active, the card shows that host instead.

Below the top card, **Whale Island · 3D Diorama** opens the offline 360° 3D cabin; see About DSH Go below.

## AI

- **Models** ([Open](dshgo://open/models)): manage providers and default models; see [Models and providers](02-models.md).
- **Permissions** ([Open](dshgo://open/permission)): control how chats run commands and edit files; see Permissions below.
- **Personalization** ([Open](dshgo://open/personalization)):
  - **Personal preferences** (local engine only): standing instructions for new chats; clear and save to remove them.
  - **Visual replies** (local engine only): on by default, letting the AI reply with charts, comparison cards and tappable options. Tap **Restart now** after changing it.
  - **Agent presets** ([Open](dshgo://open/agent-presets)): pick the default working preset for new chats, or create, copy and edit presets. Coding presets such as **Standard mode** and **PTC mode** include `bash`, `run_code` and other tools; pure persona presets may carry no tools at all.

## Capabilities

- **Phone control** ([Open](dshgo://open/phone)): see [Phone control](04-phone-control.md).
- **Web search** ([Open](dshgo://open/web-search)): set the current host's search API key or switch to **New search API**.
- **Plugins** ([Open](dshgo://open/plugins)): see [Plugins](08-plugins.md); some plugins add rows below.
- **Images and video** ([Open](dshgo://open/media)): manage the current host's media providers, API keys and default models. Image and video services for the same provider and origin can share one key (consumers are listed in details). Enter the API root URL rather than a full generation endpoint; changing origin or reusing a key across origins asks for confirmation. **Check saved configuration** validates local settings only and does not check keys, balance or model permissions online. If the plugin is missing, tap **Install on this host**; see [Chat](01-chat.md) for usage.

## Appearance

- **Theme** ([Open](dshgo://open/appearance)), **Chat text size** and **Collapse steps when done**: see [Appearance](09-appearance.md).
- **Pets** ([Open](dshgo://open/pets)): status pets, the companion room and the Workshop; see [Pets](06-pets.md).

## General

- **Interface** ([Open](dshgo://open/interface)):
  - **Simple mode**: at the top of Interface settings to put away features you don't use; see below.
  - **Mode** and home: set **Open on launch** (Work, Companion or Tavern), choose **Native** or **Web** as home, and adjust DSH Web options; see [Web mode](05-web.md).
  - Chat and shortcuts: toggle new-chat **Chat suggestions**, **Send with hardware Enter**, **Table tint**, and configure **Swipe-left shortcuts** (see [Chat](01-chat.md)).
  - **Sounds & haptics**: **Haptic feedback**, **Haptics while replying**, **UI sounds** and **Launch sound** are all on by default. Completion, approval prompts, questions and errors each have distinct rhythms and cues. Sounds follow media volume on Android and ringer volume on iPhone, and stay silent on silent or vibrate. Turning off system touch vibration usually turns off app haptics too.
- **Language**: **System**, **简体中文** or **English**.
- **Notifications** ([Open](dshgo://open/notifications)): turn on **Allow notifications**, then choose **Turn complete**, **Error or stopped**, **Needs approval**, **Questions for you** and **Show live activity** (progress in the status bar or system island). Remote-host alerts require the app running and connected; sound, banners and lock-screen visibility are managed in system settings.
- **Voice** ([Open](dshgo://open/voice)): choose the **Reading voice** ([Open](dshgo://open/voice-reading), shared by read-aloud, the companion room and voice calls), speech recognition mode (**Automatic**, **DeepSeek**, **System**, **Voice model** or **Another cloud service**), offline voice model downloads, and voice-call options (**Call background**, **Interrupt by speaking**, **Pause before she answers**, **Spoken answers**, **Speakerphone by default**, **Thinking sound** and **Keep call in background**). On iPhone, voice input uses the system recognizer with no local model downloads or live PCM captions yet; voice-call recognition requires a DeepSeek account, API key or cloud recognizer, and background calls stay on by default.
- **Performance** ([Open](dshgo://open/performance)): choose **Auto**, **Full** or **Light**, adjust glass blur, interface motion, fluid motion and **Motion details** (when animations are on, toggle **Progressive edge blur**, **Thinking text shimmer**, **Text scramble reveal** and **Dynamic toolbar motion** individually), plus **Refresh rate** (Auto / Max / System; hidden on iPhone, where iOS manages pacing).
- **Background running** ([Open](dshgo://open/background)): see [Troubleshooting](11-faq.md). Shows when setup is still needed.
- **System permissions** ([Open](dshgo://open/system-permissions)): review the system permissions each feature uses.
- **Privacy and sharing** ([Open](dshgo://open/privacy)):
  - **My shared links** ([Open](dshgo://open/shared-links)): see [Sharing and replay](07-sharing.md).
  - **Share configuration**: select the current host's settings, plugins, Workshop items, skills and personal preferences to share as a link, QR code or file (installed Workshop items on this phone can also be shared as a setup even when no host is connected).
  - **Send anonymous usage stats** ([Open](dshgo://open/usage-stats)): on by default, off anytime; see [Troubleshooting](11-faq.md).
  - **Upload chat logs to DeepSeek**: shown when the current host provides it.

## Simple mode

<!-- nav: commonSettings,hubSettingsInterface,slimTitle -->
`Settings › Interface › Simple mode` · [Open](dshgo://open/slim-mode)

Put away what you won't use: **Companion room**, **Tavern**, **Pet**, **Whale Island card** (the one atop Settings) and **Community**. Turn one off and it leaves the drawer, Mode, Settings, All features and the tips; in a settings search, Pet and Community settings that are put away are marked **Put away in Simple mode**, and tapping one brings you back here. Its data stays, and it comes back when you turn it on.

- On first launch, after you pick **This phone** or **Remote host**, the app asks once: **Keep it simple?** **Everything** changes nothing; **Simple mode** goes on to **What won't you use?**, then **Put these away**.
- Putting the **Companion room** away also turns off **Stay with me**; her memories and chats stay. Once the room is back, turn it on again in the room if you want it.
- With both the Companion room and the Tavern put away, the drawer drops its Mode button and Web is switched on the Interface page; if the mode you open on launch is put away, the app opens in Work.

## Hosts

- **Local engine** ([Open](dshgo://open/engine)) and **Remote host** ([Open](dshgo://open/remote)): see [Engine and remote hosts](03-engine-hosts.md).
- **Engine parameters** ([Open](dshgo://open/engine-settings)): **Runtime** (**Subagent**, **Agent loop**, **Command execution**) and **Plugins** (**Plugin inventory** and plugin-specific settings).

## Help and about

- **Help**: starts a new chat asking what the app can do so the AI answers from this guide (hidden in Web mode).
- **Community** ([Open](dshgo://open/community)): user groups and the forum.
- **Diagnostics** ([Open](dshgo://open/diagnostics)): inspect the environment, export a diagnostics bundle, **Let the AI read diagnostics**, or turn on **Automatic failure analysis** (off by default); see [Troubleshooting](11-faq.md).
- **About DSH Go** ([Open](dshgo://open/about)):
  - **Whale Island · 3D Diorama** and Stargazer nameplate: the top card opens the offline 360° 3D diorama, where you can verify a GitHub star to claim a unique global serial number and export a six-palette **Whale Island card**; see [Companion room, Porch and Whale Island](19-companion.md).
  - **Version**: current version and build number in parentheses, e.g. `1.8.1 (10251234)`. Shows **Update available** on the Settings hub when a release is ready.
  - **Check for updates**:
    - Android: inspect **What’s new**, tap **Update now**, then **Install** once verified (first install requires allowing app installs), or **Skip this version**. The app closes to install while keeping chats and settings. Normal layered engine updates replace only app-managed runtime components and preserve existing apt / npm / pip tools and workspaces; only a full base-system replacement requires reinstalling software outside `/root` (see [Engine and remote hosts](03-engine-hosts.md)). Builds with a different signature (such as test packages) cannot update in place and require uninstalling first, which erases chats, local runtime and settings.
    - **Installation route** (Android): besides normal installation, you can choose Shizuku or local ADB (same-signer, higher-build updates for this app only, with native confirmation; no root, no Phone control required, and no automatic retry on failure). If the system blocks installs, use **Save the package** in the update window to export the APK to Downloads/DSH-Go and re-sign it manually; re-signed packages break future official in-app updates, so prefer Shizuku or local ADB when available.
    - iOS: no in-app APK self-update; install new releases through your iOS distribution channel.
  - **Check automatically**: on by default, checking on launch or resume at most once per 24 hours after a successful check; skipped versions aren't offered again and nothing installs automatically.
  - **Star DSH Go on GitHub** and **Open-source licenses**.
>>>>>>> upstream/main

## Permissions

<!-- nav: commonSettings,featuresPermissions -->
`Settings › Permissions` · [Open](dshgo://open/permission)

<<<<<<< HEAD
- **Current chat**: shown with a chat open; changes that chat only.
- **Default for new chats**: **Read only**, **Workspace write** or **Full access**. Choosing **Full access** asks **Turn on Full access?** first. On this phone's engine it is what used to be "Auto-run commands": in chats and automations you create in the native interface on this phone's engine, the AI no longer asks before running commands or changing files. Remote hosts, Web mode, Safe mode and existing chats aren't affected. Switching back doesn't change chats created while it was on; change those in the chat's permissions.
- **Access phone files**: after you grant storage access, your phone's storage appears under /sdcard in Linux and the AI can read and write it. Turning it on or off restarts a running engine, interrupting replies in progress. Shown only with this phone's engine.
=======
- **Current chat**: shown when a chat is open; changes that chat only.
- **Default for new chats**: **Read only**, **Workspace write** or **Full access**. Selecting **Full access** asks **Turn on Full access?** first; on the local engine, native new chats and automations run commands and edit files without asking (remote hosts, Web mode, Safe mode and existing chats aren't affected). Switching back leaves already-created chats unchanged.
- **Access phone files** (local engine only): grants storage access so phone files appear under `/sdcard` in Linux for the AI to read and write. Toggling restarts a running engine and interrupts active replies.
>>>>>>> upstream/main
- **Phone control confirmation**: opens **Confirmation** on the Phone control page; see [Phone control](04-phone-control.md).
