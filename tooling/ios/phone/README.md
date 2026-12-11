<<<<<<< HEAD
# iOS phone tools

The app registers these tools through `runtime/ios/phone/plugin.mjs` and the
native `IOSPhoneBridge`. `embed-engine.sh` ships the phone modules separately
from the shared OHOS runtime archive. The on-device developer connection is
CoreDevice by default; XCTest is a separately enabled enhancement.

## What is available

- App lookup and launch use the actual developer services. Screen reading uses
  the direct CoreDevice capture service when advertised, or Instruments/DVT
  capture over the same owned RSD tunnel on older systems. DVT capture does not
  start a UI test. Swift performs local OCR, not accessibility-tree enumeration.
- A successful connection does not promise touch or typing. Those capabilities
  require the actual HID/display services. On a limited connection, results and
  the settings page say so; an input request is rejected before dispatch. The
  user may choose XCTest for the target app and obtain a new observation, or
  take over. No uncertain action or old observation is replayed across routes.
- Every phone call requires its own native foreground approval. A task grant,
  notification tap or PiP restoration does not approve the next action.
- The pet's actually playing, unsuspended PiP is an independent source of local
  engine background execution. Closing or pausing it withdraws that source;
  a separate accepted continued-processing task remains independent. An enabled
  switch is not proof that iOS is executing the app.

See the [native setup contract](../phone-control/UI-CONTRACT.md),
[backend README](../phone-self-runner/README.md), and the bilingual user guide
in `docs/guide/`. User-guide changes must be regenerated with
`python3 app/tool/guide_sync.py` so the bundled `dsh-go-guide` skill agrees.

## Shared schemas and iOS descriptions

`runtime/ios/phone/catalog.json` retains 13 tools from a historical Android
catalog. Its pinned asset SHA256 is
`ec04e096af7d632e86f9b0e39a28fbf7f74042e1df7b46db825b5cb7bbfe810e`.
The current Android catalog has additional tools and parameters; the two full
catalogs are not byte-identical. `android_shell`, `diagnostics`, `calendar_list`,
`run`, and `task` are Android-only and are not registered by this iOS plugin.
Registration uses `descriptions.mjs` for iOS-specific instructions instead of
advertising Android accessibility, a separate background display, Shizuku/ADB,
or unsupported Android intents. A new catalog tool without an explicit iOS
description fails registration. `background:true` remains unsupported on iOS.

The system-action subset includes calendar editing, dial confirmation, SMS
drafts, the system share sheet, destination-based Apple Maps navigation, and
DSH Go's own system-settings page. Alarm/timer, arbitrary settings pages, an
Android share target/map selection, and GCJ-02 coordinates are not supported.
The final save/send/share remains with the user. Clipboard access is foreground
only, with a separate restore flow for temporary CoreDevice text input.

## Validation

```sh
python3 tooling/ios/phone/check-catalog.py --repo .  # Kotlin compiler and JRE on PATH
=======
# tooling/ios/phone

iOS `mcp__phone__*` 工具插件（`runtime/ios/phone/plugin.mjs` + 原生 `IOSPhoneBridge`，由 `embed-engine.sh` 独立打入引擎）的目录校验与测试入口。详见 [../phone-control/UI-CONTRACT.md](../phone-control/UI-CONTRACT.md) 与 [../phone-self-runner/README.md](../phone-self-runner/README.md)。

## 能力与目录差异

- 默认经 CoreDevice 提供读屏（OCR，非无障碍树）与启动应用；无 HID/显示能力时拒绝输入，不自动切换或重放不确定动作；XCTest 需单独启用；每次调用均需独立原生前台批准。
- `runtime/ios/phone/catalog.json`（固定 SHA-256 由 `check-catalog.py` 校验）保留与 Android 共用的 13 个工具 schema，剔除 5 个 Android 专属工具（`android_shell`、`diagnostics`、`calendar_list`、`run`、`task`），并通过 `descriptions.mjs` 提供 iOS 专属描述（缺描述则注册失败，`background: true` 不支持）。
- 系统动作仅覆盖日历编辑、拨号确认、短信草稿、系统分享、Apple Maps 目的地导航与 DSH Go 设置页；不支持闹钟/计时器、GCJ-02 坐标或后台读取剪贴板。

## 验证命令

```sh
python3 tooling/ios/phone/check-catalog.py --repo .  # 需 PATH 含 kotlinc 与 java
>>>>>>> upstream/main
node --test runtime/ios/phone/bridge.test.mjs runtime/tests/ios-phone-descriptions.test.mjs
python3 tooling/ios/engine-smoke/test-engine-background.py  # macOS Foundation
bash tooling/ios/pet-overlay-tests/contract.sh
```
<<<<<<< HEAD

`registry-check.mjs` exercises the actual ToolRuntime/MCP adapter with the
native linked-binding fixture prepared by `build-native-check.py`; it requires
that fixture and the locked DSH dependencies.

`check-catalog.py` first verifies the pinned iOS asset hash, then compiles the
actual Android `PhoneToolCatalog.kt` and `Json.kt` with Kotlin/JRE. The catalog
references two `DiagnosticsTool` constants; the script copies the actual
`NAME` and `SECTIONS` declarations verbatim into a temporary constants-only
source so Android platform dependencies are not needed for this check.
`--kotlinc` and `--java` can select explicit executable paths.

The check compares all 13 shared tool schemas. It removes string-valued
`description` annotations recursively, while retaining the real
`intent.description` parameter. It permits only these historical differences:

- The five Android-only tools listed above may be present. An unknown tool or
  a missing shared tool fails the check.
- Android's optional literal targets `tap.text`, `type.target_text`, and
  `scroll.text` are omitted for comparison. Their known relaxed `required`
  lists are checked before restoring the historical numbered-target
  requirements: `screen,id`; `screen,id,text`; and `screen,direction`.
- Android's `tap_xy.action`, `x2`, `y2`, and `duration_ms` extensions are
  omitted for comparison.

Every other field, including types, enums, required fields and
`additionalProperties`, must match. The check does not claim that iOS has
Android's capabilities or register Android-only additions on iOS.

A desktop DVT screenshot or a fixture pass does not establish on-device
RPPairing/PiP/input operation. Record device results separately in
[DEVICE_TEST_PROGRESS.md](../phone-self-runner/DEVICE_TEST_PROGRESS.md). Never
publish pairing records, credentials, user screenshots, clipboard contents or
conversation logs as test evidence.
=======
>>>>>>> upstream/main
