# dsh-Go 架构与代码地图

<<<<<<< HEAD
> 给要改这个仓库的人（或 AI）：§0 看全局，§1 找目录，§2–§5 看各层（鸿蒙宿主在 §3B），
> §7 按「要改什么」找入口和检查，§8 查专题文档。
> 代码是事实来源；本文与源码冲突时以源码为准，发现过时请直接改这里。

## 0. 一页全貌

```text
┌──────────────────── Android App 进程（Flutter + Kotlin）────────────────────┐
│ Dart: ui/ ──Riverpod──> state/ ──DshClient(packages/dsh_client)──┐          │
│        │                                                         │ HTTP+WS  │
│        └─ MethodChannel/EventChannel ─> Kotlin 原生层            │          │
│             runtime/ PRoot 生命周期   phone/ 无障碍·Shizuku·ADB  │          │
│             update/ pet/ notify/ files/ media/ voice/ ...        │          │
└──────────────────────────────────────────────┬───────────────────┼──────────┘
                                               │ 127.0.0.1:3080    │
                                               │ 或 SSH / 中继（远程主机）
┌──────────────────────────────────────────────▼───────────────────▼──────────┐
│ PRoot Ubuntu 24.04 用户态                                                    │
│   dsh web --patch /etc/dsh-app/dsh-web.patch.yml --host 127.0.0.1 --port …  │
│     ├─ 官方 DSH 引擎（runtime/patches 打了补丁）                              │
│     └─ dsh-go-bridge（Cordis 插件：/dsh-go/v1/*，原生插件协议/伙伴/删除/配置） │
└─────────────────────────────────────────────────────────────────────────────┘
```

上图是 Android。鸿蒙版共用同一套 Dart，宿主换成 ArkTS、本机引擎换成 App 进程内的 Node，见 §3B。

iOS 复用同一套 Flutter 页面、Riverpod 状态、`dsh_client` 和引擎桥协议，宿主实现不同：

```text
Flutter Dart ── MethodChannel ──> Swift（DshPlugin / EngineChannel）
      │                                  ├─ 同进程 NodeMobile + 专门生成的 runtime.zip
      │                                  ├─ 可选 iSH Linux guest（DshGuest.framework）
      │                                  ├─ CoreDevice / XCTest PhoneRunner 手机操控
      │                                  └─ WidgetKit 伙伴小组件、语音、可选宠物 PiP
      └──────── DshClient ── 127.0.0.1 本机引擎或远程 Host
```

技术栈：

| 层 | 选型 | 说明 |
|---|---|---|
| UI | Flutter 3.47（Dart 3.13）+ Riverpod 3 | 玻璃质感用 `BackdropFilter`；手写 Notifier，无 codegen |
| 原生层 | Android Kotlin（`app/android/`）；iOS Swift（`app/ios/Runner/`） | 各自管理运行时、系统接口和手机操控；Dart 通道需逐平台实现 |
| DSH 客户端 | 纯 Dart `packages/dsh_client` | 无 Flutter 依赖，可单测；本机与远程共用 |
| 本地运行时 | Android：Ubuntu 24.04 + Node，经 PRoot；iOS：NodeMobile + iOS 专用运行时包，可选 iSH Linux guest | 两端共用上游 DSH/桥协议，但不能把 iOS just-bash 当成 Linux |

五条贯穿主线：

| 主线 | 一句话 | 入口（详见 §5） |
|---|---|---|
| 对话 | UI 订阅 session/follow 事件流，ChatTranscript 折叠成 ChatState | `state/chat_state.dart` → `dsh_client` `watch()` |
| 插件 | 引擎桥 /dsh-go/v1/* 提供 contributions/invoke/stream，App 只读渲染 | `state/plugins_state.dart`、`plugins/` |
| 手机操控 | 引擎发工具调用 → 各平台原生执行并按任务所有者结算结果 | Android `phone/`；iOS `IOSPhoneBridge`/`IOSPhoneRunner`；`state/phone_state.dart` |
| 远程 | 另开一条加密隧道（SSH 或 WebRTC/中继），复用同一个 DshClient | `packages/dsh_remote`、`remote/` |
| 自更新 | Android 检查→下载→校验→安装（可走 Shizuku/ADB 特权） | `state/update_state.dart`、`update/`（Kotlin）；iOS 不复用 APK 安装器 |

## 1. 仓库地图

| 路径 | 是什么 | 关键入口 | 备注 |
|---|---|---|---|
| `app/` | Flutter App + Android/iOS 原生实现 | `lib/main.dart`、`android/.../MainActivity.kt`、`ios/Runner/AppDelegate.swift` | 本仓库主体 |
| `packages/dsh_client/` | DSH Web API 纯 Dart 客户端（连接/RPC/mux/事件/各域 API） | `lib/dsh_client.dart`（barrel） | 不依赖 Flutter，可单测 |
| `packages/dsh_remote/` | 远程传输：账号、SSH 宿主、Noise IK 加密通道、WebRTC/中继、隧道 carrier | `lib/dsh_remote.dart` | 依赖 dsh_client 的 carrier 抽象 |
| `packages/dsh_tavern/` | SillyTavern 兼容酒馆引擎（纯 Dart，191 个测试文件） | `lib/dsh_tavern.dart` | 与 AGPL 上游同许可，来源见 NOTICES |
| `packages/dartssh2/` | vendored dartssh2 4.1.0 + 补丁 | `VENDORED.md` | app 的 SSH 链路用它 |
| `runtime/` | 引擎运行时：构建脚本、锁定补丁、桥、boot/direct 启动、iOS 特化与测试 | `build-runtime.sh`、`patches/series`、`bridge/`、`ios/` | Android 产物在 `runtime/out/<abi>/`；iOS 构建输出不入库 |
| `sdk/plugin-kit/` | 原生插件作者 SDK（schema、checker、视图解析 JS 孪生、技能） | `bin/check.mjs`、`schema/` | private 包，不发 npm |
| `examples/plugins/` | 10 个插件示例 + e2e（只覆盖 weather/usage/quick） | 各 `package.json` `scripts.check` | |
| `services/share-worker/` | Cloudflare Worker：分享链接、下载、市场/工坊、统计 | `src/index.ts` | sparse-checkout 外 |
| `market/` | 插件市场目录源码（schema/审核/构建） | `scripts/check.mjs` | sparse-checkout 外 |
| `infra/forum/` | Discourse 部署配置 | `containers/app.yml` | sparse-checkout 外 |
| `site/` | 官网与分享页静态站 | `home/`、`share/` | sparse-checkout 外 |
| `tooling/` | 构建/发版/真机脚本与 Python 工具 | `build-apk.sh`、`dev-run.sh`、`release_assets.py` | |
| `app/ohos/` | 鸿蒙 ArkTS 宿主工程（Ability、通道插件、运行时、桌面卡片） | `entry/src/main/ets/entryability/EntryAbility.ets` | Android 不读；§3B |
| `runtime/ohos/` | 鸿蒙本机引擎：Node 宿主、虚拟进程、生命周期、组成器、Linux 客体 | `package/compose-runtime.py`、`preload.mjs` | 只进 OH 组成物 |
| `tooling/ohos/` | 鸿蒙构建、ArkTS 检查、门禁、真机脚本 | `check-arkts.sh`、`run-gates.sh`、`device.sh` | `research/` 是一次性实验记录 |
| `docs/` | 设计（50）、维护合同（61）、测试（14）、用户指南、插件教程 | `architecture.md`（本文） | §8 有索引 |
| `.github/workflows/` | CI（ci/goldens/pr-gate/runtime/ohos-compile） | `ci.yml` | §9 |
| `.agents/skills/` | 内部流程技能：pr/review/audit/bug/vuln-check | `SKILL.md` | |

> **sparse-checkout**：默认工作区只检出 `.agents .github app docs examples packages runtime sdk/plugin-kit tooling`；
> `market/`、`site/`、`services/`、`infra/` 需要 `git sparse-checkout add <dir>` 才在工作区；
> root CI 会跑 market/site/services 的检查，`infra/` 没有 CI（线上运维不在普通贡献检查内）。不要为此 checkout/reset 整个仓库。

## 2. App 的 Dart 层

### 2.1 启动与外壳

```text
main.dart → app.dart(DshApp/MaterialApp) → RootGate ─┬─ 引导未完成 OnboardingFlow
                                                     └─ ModeHome ─┬─ HomeShell(原生界面)
                                                                  └─ WebHome(官方 Web)
HomeShell = [ChatScreen] + [SessionsDrawer 左] + [QuickPanel 右] + [SystemEntryHost/LinkHost（只分发，不绘制）]
```

1. `lib/main.dart`：帧探针 → 载入语言与启动画面 → 注册许可与深链 → `runApp(ProviderScope(DshApp))`。唯一的 `ProviderScope` 在这里（全仓不锁定屏幕方向，平板由自适应布局处理）。
2. `lib/app.dart`：唯一 MaterialApp；主题/语言/动效/启动层；主题按 accent/语言/blur/instant/fluid 缓存重建（`_themesFor` 的缓存键要同步扩）。
3. `lib/ui/shell/root_gate.dart`：落地页判定（`initialOnboardingStep()` 是单一判据）：引导 / 首页 / Web 兜底；负责自动起引擎与诊断发布。
4. `lib/ui/shell/home_shell.dart` + `sessions_drawer.dart` + `quick_panel.dart` + `adaptive/`：原生外壳（聊天 + 左抽屉 + 右快捷面板 + ≥840dp 自适应）。
5. 二级页统一用 `ui/shell/page_frame.dart` 的 `AppPage`（浮动返回/大标题/滚动淡出）。

### 2.2 ui/ 目录（40 个子目录，按职责分组）

| 分组 | 目录 | 说明 |
|---|---|---|
| 外壳/路由 | `shell/` `modes/` | 主壳、抽屉、快捷面板、系统入口、自适应；深链集中表在 `app/lib/links/page_links.dart`（不在 ui/ 下） |
| 聊天 | `chat/`（123 文件） | 页 `chat_screen.dart`、列表 `chat_list.dart`、行模型 `chat_rows.dart`、`render/`（Markdown/流式修补/代码块/diff）、`widgets/`（消息/工具卡）、`dsh_ui/`（App 声明式视图卡）、`composer`、`voice/` |
| 会话 | `sessions/` `session/` `replay/` | 列表、详情、导出/回放 |
| 设置 | `settings/`（六组：AI/能力/外观/通用/主机/帮助） `engine_settings/` `access/` `safe_mode/` `providers/` `account/` | 设置 hub + 子页 + 搜索索引（`settings/index/spots.dart` 是标题与页面的单一来源） |
| 引擎/连接 | `engine/` `remote/` `onboarding/` `web/` | 引擎状态与日志、远程主机、首次引导、官方 Web 兜底 |
| 扩展 | `plugins/` `cordis/` `workshop/` | 原生插件详情/列表、Cordis、创意工坊 |
| 内容功能 | `tavern/`（酒馆） `bots/` `companion/` `pets/` `star/` | 酒馆页、机器人、伙伴小屋、桌宠、Star 提示 |
| 工具 | `phone/` `terminal/` `files/` `workspace/` `agents/` `notify/` `update/` | 手机操控/审批页、终端、文件、工作区、子代理、通知、更新 |
| 分享/外观 | `share/` `share_code/` `share_hosted/` `wallpaper/` `launch/` `theme/` `common/` `features/` | 分享、壁纸、开屏、设计系统（`theme/` 主要 import l10n；个别文件 import `common/`，已有 theme↔common 循环）、功能目录 |
| 其他 | `forum/` `community/` | 论坛、社区 |

> 路由是**分散的**：页面自己 `Navigator.of(context).push(...)`（ui 下 168 处、106 个文件，其中 `MaterialPageRoute` 155 处），
> 只有深链（`app/lib/links/page_links.dart`）和设置索引（`settings/index/spots.dart`）有集中表。
> 二级页的转场统一走 `theme/page_transitions.dart`。

> **加新页面**：放 `ui/<域>/`，用 `AppPage`，状态放 `state/`（不要在 ui 里新建跨页状态）。
> 入口至少接一处：抽屉 `_openDestination`（`home_shell.dart`）/ `SettingsPageId` + `settings_pages.dart` /
> `featureSections`（`ui/features/feature_catalog.dart`）；可深链则再加 `app/lib/links/page_links.dart` 的 id 并在 `main.dart` 注册。

### 2.3 state/ 状态所有权（123 文件）

| 状态 | owner | 关键点 |
|---|---|---|
| 主机列表/SSH/ActiveHost/relay 账号 | `state/hosts_state.dart` | 写 prefs + 安全存储；`ActiveHostController` 唯一改当前主机 |
| 三路连接装配 | `state/connection_state.dart` | `_connectionForHost()` 是唯一装配点（本机/SSH/relay）；`activeConnectionProvider` 给全 App 用 |
| 单会话聊天 | `state/chat_state.dart` | `autoDispose.family(sessionId)`；mux 事件折叠、发送/停止、审批、inbox |
| 会话列表 | `state/sessions_state.dart` | hostEvents 驱动刷新；删除是占位+确认流 |
| 设置与密钥 | `state/settings_state.dart` | 普通偏好 prefs；API key/provider key 只走 secure storage |
| 插件 | `state/plugins_state.dart` + `state/plugins/` | 安装队列、失败归一、市场索引、更新后需重启引擎 |
| 更新 | `state/update_state.dart` + `update/` | 检查/下载/校验/安装/特权安装 |
| 本机运行时 | `runtime/runtime_state.dart` | **事实源在 Kotlin** `RuntimeController.status()`；Dart 只镜像 dsh/runtime/events |
| 手机操控 | `state/phone_state.dart` + `phone/` | 开关/审批应答/自检/技能；原生 `SafetyGate` 是最终门 |

> 约定：一个状态只有**一个 owner**；UI 通过 `ref.read(x.notifier).method()` 改，不直接写状态。
> 全局 provider 一律在 `lib/state/`（手写 `Notifier`/`AsyncNotifier`，无 riverpod_generator）；
> 页面级 provider 留在页面文件里，用 `UncontrolledProviderScope` 覆盖的只有测试/重放。

**聊天流式性能契约**（改聊天页必须守住）：

- `ChatScreen.build` 只 watch 一个 `select` 元组；全量 `ChatState` 只在 `ChatList.build` 里 watch。
- 行缓存 `ChatRowsCache` 依赖 item identity、「仅 draft 变化时不清 `_built`」、以及 `deriveRows` 的键比对；
  改行模型要跑 `app/test/chat/chat_rows_test.dart`、`chat_rows_cache_test.dart`、`stream_geometry_test.dart`。
- 抽屉/快捷面板共用一组 AnimationController，抽屉移动时聊天不得重建。

### 2.4 其余业务目录（app/lib）

| 目录 | 职责 | 关键入口 |
|---|---|---|
| `l10n/` | 71 组 `parts/*_{zh,en}.arb` → 合并 ARB → 生成 `gen/`（生成物入库，CI 校验不手改） | `app/tool/l10n_merge.py`、`l10n.dart` `appL10n` |
| `ui_config/` | ui.json 声明式界面：读取/校验/缓存/恢复默认（本机 `root/.dsh/dsh-go/ui.json`，远程 `workspaceFiles/`） | `ui_config_state.dart` `uiOverridesProvider`、`ui_config_source.dart` |
| `plugins/native/` | 原生插件协议客户端（contributions/view/invoke/stream/assets） | `native_state.dart`、`native_surface.dart` |
| `plugins/seams/` | 原生座位：4 个 adapter（cordis/dsh_ui_panel/pet/schema_config）+ 座位规划 | `seat_planner.dart`、`slot_catalog.dart` |
| `phone/` | 手机操控 Dart 端（通道/审批/自检/技能录放） | `phone_channel.dart`、`phone_approval.dart` |
| `diagnostics/` | 诊断快照/zip/脱敏/发布 | `diagnostics_bundle.dart`、`diagnostics_publish.dart` |
| `share_code/` `share_hosted/` | 分享码/对话导出（打码）；加密托管链接 | `conversation_redact.dart`、`hosted_client.dart` |
| `remote/` | 远程 UI 侧：链路状态、网络监测、WebRTC peer、SSH 转发 | `relay/webrtc_peer.dart`、`ssh/local_forward.dart` |
| `tavern/` `companion/` `pets/` | 酒馆逻辑、伙伴小屋、桌宠 overlay 桥 | 各自 `*_state.dart`/`*_bridge.dart` |
| `links/` `launch/` `notify/` `voice/` `usage/` `performance/` `wallpaper/` `forum/` `workshop/` | 深链、开屏、通知、语音、用量、性能、壁纸、论坛、工坊 | 各自通道/服务 |
| `dev/` | 开发探针入口（不进发行包） | `runtime_probe_main.dart` 等 |

> **ui.json 现状**：内核/解析/schema 齐全，但当前只有 4 处真正接线——
> `theme.mode`、`composer.quickActions`、`hide.pluginCapsule`、`plugins.seats`；
> `header.actions`、`emptyState.suggestions`、`drawer.*`、`density`、`shortcuts`、`pet` 已解析但 lib 内无消费者。
> 改 parser ≠ 生效，先全局搜 provider 符号。
> `app/assets/skills/dsh-go-ui/schema.json` 与 `ui_config_schema.dart` 必须同步（`app/test/ui_config/schema_sync_test.dart`）。

### 2.5 依赖方向、生成物与 l10n

- 硬规则：`ui/` 可以 import 任何目录；**`ui/` 以外不能 import `ui/`**（入口 `main.dart`/`app.dart` 除外）。
  守卫：`app/test/arch/import_direction_test.dart`（当前允许 56 条历史边，**只减不增**）；
  用 `cd app && dart run tool/import_graph.dart --edges` 看现状。**ui 内部互引不受守卫**（已有 theme↔common 循环）。
- 语言/主题不是 InheritedWidget：`appL10n` 是静态跟随，语言切换靠 `app.dart` 手动重建全树；
  widget 里优先用 `context.l10n`，不要在 `initState`/const 里缓存 `appL10n.xxx`。
- 不手改生成物：`l10n/gen/`、`app/assets/skills/*`、`sdk/plugin-kit/types/`、`lib/bridge/`、
  `lib/messages.json`、`test/parity/*`。改输入后跑对应生成器（§9）。
- l10n 链路：改 `parts/*_{zh,en}.arb`（中英同步、key 全局唯一 lowerCamel、占位符一致）
  → `python3 app/tool/l10n_merge.py` → 产物入库；CI 用 `git diff --exit-code -- lib/l10n` 防手改。

## 3. 原生层

以下 §3.1–§3.5 是 Android Kotlin 实现，集中四大块：引擎运行时、手机操控、外设/通知、自更新。

### 3.1 注册与入口

`MainActivity.kt`：单例 FlutterEngine（`dsh-main`）+ 一次注册 26 个插件；处理 `dsh/app` 通道、启动画面、刷新率。

### 3.2 引擎运行时（`.../runtime/`）

Android/iOS 后台执行的机制、系统回收恢复和三方方案取舍见 [后台运行](design/background-execution.md)。

| 文件 | 职责 |
|---|---|
| `RuntimePlugin.kt` | `dsh/runtime` + `dsh/runtime/events`：install/start/stop/reset/safe/LKG |
| `RuntimeController.kt` | 引擎生命周期单例：Phase 状态机、`runGen/stopGen` 运行代、健康/重启决策 |
| `RuntimeInstaller.kt` | rootfs 安装/升级/reset/保留：`filesDir/runtime/{rootfs,rootfs.version,staging}`；`filesDir/runtime.reset` 与 `filesDir/runtime-keep` 在同级 |
| `DshProcess.kt` | PRoot/direct/tawc 启动、日志泵与 token 识别、`/proc` 归属清理 |
| `DshService.kt` | 前台服务：安装/运行/停止、通知、网络回调 |
| `SafeMode.kt` | 救援 profile 与失败决策（崩溃后自动重启的策略） |
| `EngineUpgrade.kt` / `RuntimeUpgradeCompatibility.kt` | 分层升级事务（prepare/pending/version/done）与兼容拒绝 |

> **事实源**：本机引擎状态只认 `RuntimeController.status()`；Dart `LocalRuntimeController` 是只读镜像。
> `EngineUpgrade` 的 `ENGINE_PATHS` 与 `rtbuild.py` 的清单必须一致，否则升级被兼容检查拒绝。

### 3.3 手机操控（`.../phone/`）

`McpServer`/`PhonePlugin`（`dsh/phone` 通道）→ `PhoneCore`/`PhoneTasks`（任务状态机）→
`SafetyGate`（最终审批门）→ 执行器：`a11y/`（无障碍读屏与操作、OCR、浮层、受保护页面）、
`background/`（不打扰模式特权虚拟屏/Shizuku/ADB）、`shell/`（Android shell 会话）。
技能录放在 `phone/skills/`；自检在 `phone/selfcheck/`。
手机工具与提示词由 Kotlin 侧注入：`PhoneGuest.kt` 启动时往 rootfs 写 `/opt/dsh-app/phone/{relay.cjs,phone.patch.yml}`，用 `--patch` 挂上 `@deepseek-ai/dsh-mcp-client`（serverName=phone）；`PhoneToolCatalog.kt` 定义固定工具集；`GuestSetup.kt` 把 `PhoneGuest.AGENTS_SECTION` 写进 `$DSH_HOME/AGENTS.md`。`dsh-go-bridge/lib/native/` 只实现原生插件协议（contributions/views/stream/invoke），与手机工具无关。

### 3.4 其余原生块

| 目录 | 职责 |
|---|---|
| `update/`（含 `privileged/`） | 自更新：APK 下载/校验/安装，Shizuku/ADB 特权安装与恢复 |
| `pet/` | 桌宠悬浮窗、精灵渲染、边缘吸附、菜单/截图 |
| `notify/` | 通知、实时活动（Live Activity）、回合提醒、通知动作回调 |
| `files/` `media/` `nativemedia/` | 文件选择器/保存、相册权限队列、视频/音频/麦克风、JS 预览 |
| `launch/` `icons/` `shortcuts/` `tile/` | 开屏、桌面图标、快捷方式、磁贴 |
| `links/` `share/` `theme/` `islands/` `voice/` `usage/` `performance/` `web/` `mlkit/` `i18n/` | 深链、分享接收、动态取色、插件岛、语音、用量、性能策略、Web 文件、ML Kit、原生文案 |

### 3.5 平台通道（Dart ↔ Kotlin）

| 通道 | 用途 | 形态 |
|---|---|---|
| `dsh/runtime` + `dsh/runtime/events` | 引擎安装/启动/停止/重置、状态/日志/进度/通知事件 | Method+Event |
| `dsh/phone` + `/events` + `/preview` | 手机操控方法面、任务事件、预览图 | Method+Event |
| `dsh/update` | 自更新安装 | Method |
| `dsh/app` | 置前台、时区等应用级查询 | Method |
| 其余 `dsh/files` `dsh/diagnostics` `dsh/share` `dsh/notify` `dsh/native-media` `dsh/voice` `dsh/islands` `dsh/web-files` `dsh/launcher_icon` `dsh/picture_shortcut` `dsh/dynamic_color` `dsh/launch` `dsh/launch_clip` `dsh/links` `dsh/shortcuts` | 各功能域 | 以各目录的 `*Plugin.kt` 与 Dart 端 `*_channel.dart` 为准 |

> `dsh/runtime` 的方法/状态模型以 `app/lib/runtime/runtime_bridge.dart` 为准
> （`RuntimeStatus`/`RuntimePhase`/事件类型都在那里；本文不再复制方法表）。

### 3.6 iOS 原生层（Swift）

`app/ios/Runner/AppDelegate.swift` 注册 `DshPlugin`，后者把文件、通知、相册、语音等通道接到同一 Flutter 引擎。`EngineChannel.swift` 实现 `dsh/runtime`：在 App 沙盒安装运行时，启动同进程 NodeMobile 的 `dsh web`，把本机地址与状态交给 Dart；Dart 的 `LocalPaths.load()` 在首帧前向它读取 `guestRoot`，新会话才会使用真实的 iOS 工作目录。iOS 工程用 Swift Package Manager，包含单独签名的 NodeHost、原生 addon 和可选 `DshGuest.framework`，见 [`app/ios/README.md`](../app/ios/README.md)。

| 入口 | 职责与边界 |
|---|---|
| `runtime/ios/`、`tooling/ios/prepare-engine.sh`、`specialize-runtime.py` | 在验证过的共享运行时组合上做 iOS 特化，生成 `Engine/runtime.zip`；NodeMobile 24.22.1 与 framework 随 App 签名，不把 Android PRoot/APK 产物直接放进 IPA |
| `tooling/ios/ish/`、`GuestChannel.swift` | 可选 Linux guest。未安装时用 just-bash；安装 guest 后才有真实 Linux 环境，Python 等包还取决于 guest 内实际安装情况 |
| `runtime/ios/phone/`、`IOSPhoneBridge.swift`、`IOSPhoneRunner.swift` | 引擎的手机工具请求以运行代/会话所有者绑定，经原生任务授权后选择 CoreDevice 或已启用的 XCTest；失败结果不自动跨路线重放 |
| `IOSPhoneCoreDevice.swift`、`IOSPhoneSelfRunner.swift`、`PhoneRunner/` | CoreDevice 负责可用的应用控制和观察；本机缺少输入服务时，已签名的独立 PhoneRunner 承担 XCTest 元素观察与点按。能力以设备实际服务和用户设置为准 |
| `IOSPhoneTaskConsent.swift`、`ContinuedRun.swift` | 每个手机任务首次在前台授权，最长 30 分钟；后续普通动作可在目标 App 前台继续。离开 DSH Go 时才请求 iOS 26 持续任务，系统可拒绝、过期或中止；画中画不是手机操控准入条件 |
| `CompanionWidget/`、`IOSCompanionWidget.swift` | WidgetKit 小/中尺寸伙伴卡；主 App 写有限展示快照到专用 Keychain，扩展只读快照，不分享 Host 凭据 |
| `PetOverlay/IOSPetOverlay.swift`、`VoiceChannel.swift`、`IOSAudioSessionCoordinator.swift` | 像素宠物 PiP 默认关闭且可选；`dsh/voice` 负责系统听写/录音，`dsh/speech` 负责通话与朗读 PCM，音频会话由原生协调器管理 |

iOS 仍有明确缺口：内置视频预览、通话实时 PCM 字幕、网页伙伴画中画渲染和 APK 式自更新没有等价原生实现；相关入口须降级或隐藏。每次共享 Flutter 新增平台通道，都要核对 iOS 注册及方法返回类型；当前清单和轻量 CI 检查在 [`tooling/ios/CHANNEL_COVERAGE.md`](../tooling/ios/CHANNEL_COVERAGE.md)。真机上的后台持续执行、XCTest 输入与可选 guest 软件包不能由模拟器编译推断。

## 3B. 鸿蒙宿主层（ArkTS）

> 同一套 Dart（`app/lib`），宿主换成 `app/ohos/`（ArkTS，105 个 `.ets`），本机引擎换成 App 进程内的 Node。
> 现状、能力差异和每个通道的协议在 [`docs/design/harmonyos/README.md`](design/harmonyos/README.md)；本节只给地图。

```text
┌──────────────── 鸿蒙 App 进程（oh-flutter 3.47.9-ohos + ArkTS）─────────────────┐
│ Dart: 与 Android 同一份 app/lib；operatingSystemProvider == 'ohos' 时按功能分支   │
│   └─ MethodChannel（与 Android 同名：dsh/runtime、dsh/files、dsh/speech …）       │
│ ArkTS: entryability/ → plugins/（各通道）  runtime/（安装、生命周期、后台任务）   │
│        phone/（系统操作）  companion/ formability/ widget/（伙伴桌面卡片）         │
│   └─ NativeHost 首次按需加载 libdsh_host.so（Ark N-API）                          │
│        └─ C ABI → libnode.so：Node 24.22.1 --jitless，独立线程，一进程只启动一次  │
│             dsh web + dsh-go-bridge，补丁 = 公共链 + OH 覆盖补丁                  │
│             虚拟进程 runtime/ohos/process：just-bash、JS rg、isomorphic-git、     │
│             node 脚本走 Worker；可选 Linux 客体（TinyEMU，libdsh_linux.so）       │
└──────────────────────────────────────────────────────────────────────────────────┘
```

和 Android 的根本差别：没有 PRoot、不能 exec 外部程序、不能加载任意 native addon、不能在别的 App 上面画东西或读屏。
因此手机操控换成「系统操作」（打开应用/系统页、通知、剪贴板，`ets/phone/`），App 外宠物、悬浮条、无障碍不存在；
命令行工具要么由虚拟进程实现，要么交给可选的 Linux 环境，要么连电脑。

| 部分 | 位置 | 说明 |
|---|---|---|
| ArkTS 工程 | `app/ohos/entry/src/main/ets/` | 构建与现状见 [`app/ohos/README.md`](../app/ohos/README.md)；凭据见 `app/ohos/secrets.md` |
| 原生宿主 | `app/ohos/entry/src/main/cpp/`、`runtime/ohos/native/`、`runtime/ohos/node/` | `libdsh_host.so`（hvigor 现编）、`libnode.so` 等由 `build-hap-libs.py` 构建 |
| 运行时组成 | `runtime/ohos/package/compose-runtime.py` | 一个 Stored `runtime.zip` 放在 HAP rawfile，安装时逐文件核 size/SHA |
| 引擎补丁 | `runtime/patches/series` + `pins.json` 的 `targetSets` | `series` 是唯一顺序；`android` 集合等于 main 的整条链，`ohos` 集合是公共链加 `ohos-*` 覆盖补丁。**新补丁必须登记进两个集合之一或两者**，否则 rtbuild 拒绝构建 |
| OH 专属 JS | `runtime/ohos/{process,lifecycle,capabilities,publication,linux,net,plugins,preload.mjs}` | 只进 OH 组成物，Android 运行时字节不受影响 |
| Dart 分支 | `state/android_features.dart` | `operatingSystemProvider`、`androidSystemFeaturesProvider`；另有少量 `*_ohos.dart`（语音、Linux、附件、空闲诊断） |
| 无 OH 版的插件 | `app/ohos/pubspec_overrides.ohos.yaml`、`tooling/ohos/vendor_platform_switches.py`、`patch_framework.py` | 只在构建 HAP 时生效，不影响 Android |
| 用户指南 | `docs/guide/harmony/` | 鸿蒙版单独一套，`guide_sync.py` 生成 `app/assets/skills/dsh-go-guide/harmony-*` |

规则：

- **按功能放开，不全局放开。** 能在鸿蒙实现的功能直接走同一套 UI；做不到的才用 `androidSystemFeaturesProvider` 或 `operatingSystemProvider` 隐藏，并在鸿蒙指南里写明替代。隐藏是最后手段。
- **鸿蒙和 iOS 都不是「安卓」。** `androidSystemFeaturesProvider` 在两者上都是 false，所以它只能表示「没有安卓专属功能」；只属于鸿蒙的东西（系统操作、Linux 环境、`SettingsIndex.ohosLink`、`ohosOnly` 页面）一律判断 `operatingSystemProvider == 'ohos'`，iOS 也有的安卓功能用 `SettingSpot.iosToo`。
- **Android 不变。** 鸿蒙改动不能改变 Android 的运行时字节和行为：门禁里 `android-targets`、`android-version-tree` 对照 main 的运行时，`runtime/locks/android-recipe-compat.json` 记录允许的差异。
- **严格 ArkTS。** for-of 变量要显式类型、子类传给 `Error` 参数要 `as Error`、静态方法里不能用 `this`；`check-arkts.sh` 能在 Linux 上真编译查出来。
- **Dart 产物只在 macOS 上编。** oh-flutter 的 AOT 工具只发 macOS 版，`.github/workflows/ohos-compile.yml` 在推到 `claude/harmonyos-ohos` 或 `ohos/**` 时编出 `ohos-aot-<sha>`；HAP 的打包、签名、安装都在 Linux 上做。

## 4. 包

### 4.1 dsh_client（连接层，40 个导出文件）

```text
DshConnection      单个 Host 的物理连接：launch-token → cookie、Host 头、HTTP/WS upgrade
  └─ DshCarrier    传输抽象；默认 DshHttpCarrier（POST /api/<endpoint> + WS）
       ├─ DshRpc     unary Typert 调用（{type:client-request,rpcId,method,payload}）
       └─ DshMux     /api/remote.mux 逻辑流 + $events ready 世代 + 重连退避
            └─ DshClient  会话/提示/审批/模型/工作区/插件/终端…（27 个 *_api.dart extension）
                 └─ ChatTranscript  $events → 聊天条目 reducer
```

- 业务/网关错误：**HTTP 200 + `result.ok:false`**；只有传输拒绝用 4xx。
- 错误类型 `DshRemoteException`（Host 决定）vs `DshCarrierRefusedException`（管道故障）要分清。
- 没导出的内部件：`background_session_read`、`rpc_envelope` 等只供 `lib/src/` 内部 import（barrel 头注释只列 5 层，不列它们）。

### 4.2 dsh_remote

`RemoteAccount`（登录/设备/Host 目录/key pinning）→ `RemoteServerApi`（REST）+
`RelayTransport`（控制 WS）→ `WebRtcTransport`（LAN/P2P/TURN）或 Relay 数据面 → Noise IK `SecureChannel` →
`RemoteRpcClient` → `RemoteTunnelCarrier`（实现 `DshCarrier`，交给普通 `DshClient`）。
Control 已确认 lease 且独立数据面仍存活时，仅恢复 Control，保留 Noise/RPC/事件流；数据面断开或 recovery 被拒绝时，
由既有 mux 建立新 tunnel、新 Noise 与新 `$events` 世代，不重放结果未知的 RPC。票据仅在 transport 内存保存，关闭/换 Host/登出时清除。
端点白名单 `harnessRemoteAllowlist` 与上游 Host 插件版本耦合，新增端点前先看它。

对话备份走 `RemoteSessionTransfer` 的顶层 `session.transfer.*` Noise RPC，不经 Harness 端点白名单。
`state/session_backup_state.dart` 连接当前会话与私有备份存储，`ui/remote/session_backup_page.dart` 提供单条／工作区备份和恢复；
`remote/session_backup/backup_store.dart` 用系统安全存储中的随机密钥加密文件和清单，提交前持久保存待核对记录。
Remote 一次只连一台主机，跨主机复制采用先备份、再切换恢复，不另建第二套设备身份。

Remote WebUI 通过 `RemoteDshWeb` 在原 Noise 连接上串行调用 `dsh.web.open/close`，不经 Harness 业务白名单。
`state/remote_web_state.dart` 观察当前会话能力，`ui/web/dsh_web_launcher.dart` 把它并入各个「网页版」入口（`RelayDshWeb`），`ui/remote/remote_web/` 负责同源自提交表单换票、同源导航与页面收尾；
访问票据不进入 URL、日志或持久化存储，普通刷新只 GET 干净根地址。原生 WebView 的隔离能力按平台实际 API 使用，
不清空全局 Cookie；RPC／HTTP 的明确 429 使用友好繁忙提示，其余连接失败不猜测成限流。

### 4.3 dsh_tavern / dartssh2

酒馆引擎（SillyTavern 兼容：角色卡/世界书/宏/斜杠命令/正则）纯 Dart；dartssh2 是 vendored 上游加压缩补丁。

## 5. 协议与数据流

### 5.1 一次对话

```text
UI 输入 ─> ChatController.send() ─> DshClient.prompt(sessionId, text)
                                    │ POST /api/session/prompt（RPC 信封）
引擎 ─> $events 流 ─> DshMux ─> DshClient.watch(sessionId) ─> ChatTranscript.apply() ─> ChatState ─> UI
         （快照 + 连续 seq 事件 + assistant-stream 增量；断线重连后重开 follow 并重新快照）
```

- 审批/提问：引擎发 `approval/request`/`user-questions/request`，客户端经 `$events/result` 应答；
  断线重连后按同一 `eventId` 重投，已结算的不重放。
- 发送结果未知（连接中断）：同一内容重发复用 requestId，由 Host 去重。
- `watch()` 保证：每世代先快照；durable 事件 seq 严格连续；assistant revision 跳跃强制重同步；
  连续 6 次瞬时失败结束；401/403 等下一次登录。

### 5.2 RPC 与 mux

- RPC：`POST /api/<namespace>/<method>`，body `{type:"client-request",rpcId,method,payload:{args}}`；
  响应 `{type:"server-response",rpcId,result:{ok,value|error}}`。
- mux：WebSocket `/api/remote.mux`；每世代先开 `$events` 流，首帧必须 `ready`；
  帧词汇 `open/item/end/cancel`（上行）、`item/end/error`（下行）。跨 socket 不重放任何东西。

### 5.3 bridge（/dsh-go/v1/*）

| 路由家族 | 提供 | 消费方 |
|---|---|---|
| `/capabilities` `/inventory` `/occupancy` | 能力协商、boot/桥版本、卸载占位表 | `dsh_client/src/dsh_go_api.dart`、`client_inventory_api.dart` |
| `/contributions` `/views/...` `/invoke` `/assets/...` | 原生插件协议 v1（清单/视图/调用/资源） | `plugins/native/`、`state/plugins_state.dart` |
| WS `/stream`、`/media/...`、`/files/{id}/upload` / `complete` | 插件流、媒体、文件选择 | `ClientNativeBridge` |
| `/plugin-config`（含 `/{entryId}`） | 插件配置编辑（含安全字段路径 `error.path`） | `plugin_config_state.dart` |
| `/sessions/deletion` `/sessions/delete` | 安全删除会话（须先读 `supported:true`） | `session_deletion_state.dart` |
| `/companion/...` | 伙伴状态/事件/记忆/召回/signals | `companion/`、`dsh_client companion_*` |

- 错误统一 `{error:{code,message}}`；未知路由 404 `route-not-found`（旧桥降级判据）。
  完整契约：`docs/design/bridge-contract.md`。
- 注入方式：本机 = rtbuild 生成 `/etc/dsh-app/dsh-web.patch.yml` + `dsh web --patch`；
  远程 = 插件包的 `dsh.bundle.patch`。`cordis.patch.yml` 里 `# --- shared rows ---` 是构建切分标记，改缩进会构建失败。
- 新增路由要同时改：`bridge/lib/index.js`（分派 + `CAPABILITIES`）、`bridge-contract.md`、客户端消费端。

### 5.4 运行时构建与分层升级

```text
DSH npm 前缀（runtime/locks）→ rtbuild 按 series 应用目标平台的补丁（pins 双哈希校验）
  → 加 bridge/boot/direct/patch.yml → assemble → runtime/out/<abi>/assets/runtime/
       ├─ manifest.json（版本/baseId/分层或单包）
       └─ rootfs-<abi>.tar.xz（schema 1）或 base+engine 两层（RUNTIME_LAYERS=1，schema 2）
→ Gradle flavor 打为 APK 资产
```

上图是 Android 构建链。iOS 则从同一 DSH 版本和桥出发：`runtime/ohos/package/prepare-inputs.py` 先准备隔离的 npm 前缀，`compose-runtime.py` 组合共享运行时，再由 `tooling/ios/specialize-runtime.py` 换入 iOS 的图像、存储与原生 addon 路径；`tooling/ios/prepare-engine.sh` 把 `runtime.zip`、NodeMobile 和 addon/framework 输入放到 `app/ios/Engine/`。Xcode 编译 iOS framework 并嵌入 App，产物与缓存不进 git。可选 iSH guest 单独构建，不是共享运行时 ZIP 的替代。

升级：`manifest.upgrade` → `RuntimeInstaller` 解 staging → `EngineUpgrade` 事务
（`engine.prepare` → `engine.upgrade` → 换入 → `rootfs.version`）→ 只替换固定引擎路径，
用户 `/root` 数据保留；中断在任一步由 recover 续跑。详见 `docs/design/runtime-layers.md`。

### 5.5 补丁（runtime/patches）

- `series` 定序；`pins.json` 记录每个 DSH 版本的 before/after 哈希链；无 fuzz，
  每个 hunk 必须唯一匹配。`targetSets` 显式列出 Android 与 OHOS 公共/平台补丁；
  iOS 消费验证过的共享组合后另做特化，改 `series` 时要复核 iOS 组合链。
- 改一个补丁 = 改 `.diff` + `pins.json --record` + 同名 `runtime/tests/<name>.test.mjs`
  + `docs/maintenance/<name>-contract.md`。改 `DSH_VERSION` 要全量重 pin。
- `zzzzzz-session-deletion.diff` 文件名是 rtbuild 的硬编码开关，别改。

### 5.6 打包与本地连接

- Android Gradle 产品风味 `abi`：`arm64`（真机）/ `x64`（模拟器）；各风味只带自己的
  `runtime/out/<abi>` 资产与 jniLibs，并设 `abiFilters`；`targetSdk = 28`（与 Termux 同，避开
  Android 10+ 对私有目录 exec 的限制），`minSdk = 26`。
- 构建：`tooling/build-apk.sh`（默认 release arm64，`-f x64` / `-f all`），versionCode 按构建时间生成。
- proot 等可执行文件以 `lib*.so` 放 jniLibs，`useLegacyPackaging = true` 使其解压到 `nativeLibraryDir`。
- Android 本地连接：原生层启动 `dsh web --host 127.0.0.1 --port 3080 --no-open`，从 stdout 解析 token；
  Dart 侧 `dsh_client` 用 token 换 cookie（`dsh-auth-<base64url(sha256(authority))>`，30 天，绑定 host:port），
  之后 HTTP/WS 带 cookie、不带 Origin；WebView 兜底直接打开 `http://127.0.0.1:3080/?token=…`。
- iOS Xcode 用 `Runner.xcworkspace`、Swift Package Manager；带本机引擎的构建必须先运行
  `tooling/ios/prepare-engine.sh`。`EngineChannel` 在 App 内启动 NodeMobile 和本机 `dsh web`，
  通过实际端口与 token 建立本机连接；不能把 Android 的固定端口或 APK 安装器带过来。

## 6. 关键约束速查

1. **状态单一 owner**：见 §2.3；跨页状态放 `state/`，UI 不新造全局状态。
2. **不改生成物**：§2.5、§4.1 列出的文件只改输入再跑生成器。
3. **依赖方向**：`ui/` 外不 import `ui/`（守卫只减不增）。
4. **危险操作**：删会话/权限/凭据以 Host 实际回答为准；失败给稳定错误码，不静默吞。
5. **协议改动**：客户端/桥/插件协议改一处要查另一端的调用方与旧版本兼容。
6. **验证边界**：手机操控、PRoot、直接启动、更新安装必须真机验证；桌面/CI 不能替代。
7. **本机限制**：这台开发机是手机，默认不跑全量测试/编译，见 `AGENTS.local.md`。
8. **鸿蒙**：按功能分支、不全局放开；不改变 Android 的运行时字节；新引擎补丁登记进 `pins.json` 的 `targetSets`（§3B）。
9. **iOS 准入**：共享 Dart 通道编译通过不代表 Swift 已注册；查看
   `tooling/ios/CHANNEL_COVERAGE.md`，并在实际 iPhone 上验收手机操控、可选 guest 与覆盖安装。

## 7. 改哪儿：任务导航

| 要改什么 | 先读 | 主要文件 | 检查 |
|---|---|---|---|
| 聊天页/消息渲染 | `docs/design/rendering.md`、§2.2/§2.3 | `ui/chat/**`、`state/chat_state.dart`、`dsh_client transcript.dart` | `(cd app && flutter analyze && flutter test)`（本机禁止全量） |
| 流式性能 | §2.3 | `ui/chat/chat_list.dart`、`chat_rows(_cache).dart` | `app/test/chat/chat_rows*_test.dart` |
| 新建页面/设置项 | `docs/design/settings-ia.md`、§2.2 | `ui/features/feature_catalog.dart`、`settings/index/spots.dart` | 同上 + 截图 |
| 文案/本地化 | §2.5 | `l10n/parts/*.arb`（中英） | `python3 app/tool/l10n_merge.py --check` |
| 用户指南 | §8 | `docs/guide/**` | `python3 app/tool/guide_sync.py --check` |
| 匿名使用统计 | [埋点与报表设计](design/usage-metrics.md) | `app/lib/usage/`、`services/share-worker/` | App 日账本、Worker 接收与报表测试；新来源另做端到端对账 |
| 原生插件协议/座位 | `docs/design/native-plugins.md`、`plugin-seams.md` | `plugins/native/`、`plugins/seams/`、`sdk/plugin-kit` | `cd sdk/plugin-kit && npm test` |
| 桥路由 | `docs/design/bridge-contract.md` | `runtime/bridge/**`、`dsh_client dsh_go_api.dart` | `node --test runtime/tests/*.test.mjs` |
| 引擎补丁/升级 | §5.4/§5.5、`docs/maintenance/*-contract.md` | `runtime/patches/**`、`runtime/build-runtime.sh` | `python3 -I runtime/tests/test_patch_dsh.py`（构建需 x86_64 主机） |
| 本机引擎生命周期 | `docs/design/runtime-cold-start.md` | Kotlin `runtime/`、`state/engine_control.dart` | 真机 + `(cd app/android && gradle :app:testArm64DebugUnitTest)` |
| 手机操控 | `docs/design/phone-*.md` | Kotlin `phone/`、`state/phone_state.dart` | 真机 |
| iOS 引擎 / guest | §3.6、`app/ios/README.md` | `EngineChannel.swift`、`runtime/ios/`、`tooling/ios/prepare-engine.sh` | iOS compile/guest CI + 真机启动 |
| iOS 手机操控 | §3.6、`tooling/ios/phone-self-runner/README.md` | `IOSPhoneRunner.swift`、`IOSPhoneCoreDevice.swift`、`PhoneRunner/` | CoreDevice 服务探测、真机截图/输入/返回，逐项核对 |
| iOS 小组件 / 语音 / PiP | §3.6、`tooling/ios/CHANNEL_COVERAGE.md` | `CompanionWidget/`、`VoiceChannel.swift`、`PetOverlay/` | 对应原生/Flutter 测试 + 真机行为 |
| 远程连接 | `docs/testing/remote-*.md` | `packages/dsh_remote`、`app/lib/remote/` | `cd packages/dsh_remote && dart test` |
| 自更新 | `docs/design/self-update-installation.md` | `state/update_state.dart`、Kotlin `update/` | `dart test` + 真机 |
| 插件 SDK | `docs/plugins/README.md`、`sdk/plugin-kit/README.md` | `sdk/plugin-kit/**` | 按序生成链（§9） |
| 插件市场 | `docs/design/plugin-market.md` | `market/**`、`state/plugins/plugin_market.dart` | `cd market && npm test` |
| CI/构建 | `docs/release.md`、`CONTRIBUTING.md` | `.github/workflows/**`、`tooling/**` | 看 `CI OK` |
| 鸿蒙功能/通道 | §3B、`docs/design/harmonyos/README.md` 与对应专题 | `app/ohos/entry/src/main/ets/plugins/`、Dart 侧同名通道、`state/android_features.dart` | `tooling/ohos/check-arkts.sh`、对应 `runtime/tests/ohos/` 或 `tooling/ohos/tests/` |
| 鸿蒙本机引擎 | `docs/design/harmonyos/README.md` §1–§2 | `runtime/ohos/**`、`app/ohos/.../ets/runtime/` | `bash tooling/ohos/run-gates.sh`（`tooling/ohos/GATES.zh.md`） |
| 鸿蒙用户指南 | §8 | `docs/guide/harmony/**` | `python3 app/tool/guide_sync.py --check` |

## 8. 文档索引（docs/）

| 目录 | 数量 | 什么时候读 |
|---|---|---|
| `docs/architecture.md` | 1 | 本文，全局入口 |
| `docs/design/` | 50 | 实现规格/方案：改对应子系统前读（`bridge-contract`、`native-plugins-*`、`runtime-*`、`plugin-*`、`settings-ia`、`rendering`、`roleplay-*`、`pets`、`companion`、`phone-*`、`share-*`、`self-update-installation` 等） |
| `docs/maintenance/` | 61 | 45 份 `*-contract` 是某行为/补丁的合同（复现+边界+测试），改对应代码前读；其余是故障/迁移记录 |
| `docs/testing/` | 14 | 真机/专项验证记录（remote、self-update、android-shell 等） |
| `docs/guide/` | 12+12 | 用户指南（中文/英文），App 内置技能输入；`docs/guide/harmony/` 是鸿蒙版单独一套 |
| `docs/design/harmonyos/` | — | 鸿蒙宿主与本机引擎：`README.md` 是总览和现状，其余是逐个通道/组件的协议与证据 |
| `docs/plugins/` | 23+23 | 插件作者教程（含能力边界、发布与上架） |
| `docs/pets/` | 2 | 宠物包作者指南（格式/导入/校验/发布） |
| `docs/live2d/` | 2 | Live2D 伙伴作者指南（素材包/适配/限制/许可） |
| `docs/release.md` | 1 | 发版、构建号、签名、渠道 |
| `docs/roadmap.md` / `official-parity.md` / `changelog.md` | 3 | 方向、与官方客户端对照、变更记录 |
| `docs/i18n-*.md` / `docs/phone-eval/` / `docs/ops/` | — | 增量文案流程、评测、运维 |

## 9. 验证与 CI

按改动面选命令，PR 里写实际执行结果（完整说明见 `CONTRIBUTING.md`）：

| 改动面 | 命令 |
|---|---|
| Flutter 应用 | `(cd app && flutter pub get && flutter analyze && flutter test)` |
| Dart 包 | `(cd packages/dsh_client && dart pub get && dart analyze && dart test)`；dsh_remote / dsh_tavern 同理 |
| 桥/补丁 | `node --test runtime/tests/*.test.mjs`；`python3 -I runtime/tests/test_patch_dsh.py`；`bash runtime/tests/run-guard-tests.sh "$DSH_PREFIX"`、`bash runtime/tests/run-native-tests.sh "$DSH_PREFIX"` |
| 插件 SDK | `(cd sdk/plugin-kit && npm install && npm test)`（含生成物过期检查） |
| 生成链（改 SDK/bridge/schema 后按序） | `gen-types → sync-bridge → sync-messages → gen-parity → sync-skill` |
| 文案 / 指南 / 教学技能 | `l10n_merge.py --check`、`guide_sync.py --check`、`sync-skill.mjs --check` |
| Android JVM | `(cd app/android && gradle :app:testArm64DebugUnitTest)`（需 JDK17） |
| 真机 | `tooling/dev-run.sh`（热重载）/ `tooling/build-apk.sh`；真机结论不能由桌面替代 |
| 鸿蒙 ArkTS | `tooling/ohos/check-arkts.sh --sdk <OpenHarmony SDK> --hms-stubs`（严格 ArkTS 真编译，Linux 可跑） |
| 鸿蒙全量门禁 | `bash tooling/ohos/run-gates.sh --config <inputs.json> --out <dir>`：运行时、虚拟进程、通道、Flutter、与 main 的 Android 对照；输入见 `gate-inputs.example.json` |
| 鸿蒙真机 | Actions `ohos-aot-<sha>` → `check-arkts.sh --full …` → `tooling/ohos/device.sh install <hap>`（见 `app/ohos/README.md`） |
| iOS | `python3 -B tooling/ios/test-channel-contract.py`；`iOS compile`/`iOS guest`/`iOS UI tour` CI；Xcode unsigned 编译和签名后的真机安装分别记录 |

CI：`.github/workflows/ci.yml` 按 paths-filter 在 PR 上跑改动涉及部分，push `main` 全量，看 `CI OK`；
`ios-compile.yml`、`ios-guest.yml`、`ios-ui-tour.yml` 在相关路径改动时检查 iOS 编译、运行时与界面（含 `main`），
不能代替签名和 iPhone 真机结果；`ohos-compile.yml` 在推到 `claude/harmonyos-ohos`、`ohos/**` 时于 macOS 编鸿蒙 Dart 产物（`ohos-aot-<sha>`）；
`pr-gate.yml` 关闭外部 PR；`goldens.yml` 手动渲染 golden。
本机（手机）默认只做静态阅读/轻量检查，不跑全量测试/编译（`AGENTS.local.md`）。
=======
> 源码与测试是唯一事实源；本文与源码冲突时以源码为准。本文仅记录跨端通用结构，不写易过期的数量统计或私有环境假设。

## 给 AI Agent 的读图与改码导航协议

1. **10 秒定位垂线**：改任何功能先查 **§3 功能垂线矩阵**，直接命中 `UI 入口 → State/逻辑 → Client/Bridge/原生/云端 → 契约/生成脚本 → 最小验证命令`，只读目标垂线的真实源码与单测，不翻无关历史文档。
2. **源码优先、写短写直**：确定边界与状态归属看 **§2**；遇跨端差异看 **§0 三端对照**；需细节契约再按 **§5** 读对应活文档。不要假设某通道三端均已注册，也不要把 `app/lib/ui_config/` 解析过的字段当成已接线。**写码拒绝把已有大文件继续塞肥（新职责按模块自然拆小），拒绝过度防御性编程与脑补需求外的严苛条件/范围校验**。
3. **跨层联动必查清单**：
   - **新页面 / 设置项**：页面放 `app/lib/ui/` 对应域目录并用 `AppPage`（`app/lib/ui/shell/page_frame.dart`）；跨页状态放 `app/lib/state/`；入口至少接一处：`app/lib/ui/shell/home_shell.dart`（抽屉 `_openDestination`）/ `app/lib/ui/settings/index/spots.dart` + `app/lib/ui/settings/index/settings_pages.dart` / `app/lib/ui/features/feature_catalog.dart`；可深链则补 `app/lib/links/page_links.dart`（必要时在 `app/lib/main.dart` 注册）。
   - **新平台通道（`dsh/*`）**：同步核对 Android `DshFlutterEngine.kt`、iOS `DshPlugin.swift` + `tooling/ios/CHANNEL_COVERAGE.md`、OHOS `EntryAbility.ets`，并跑 `python3 -B tooling/ios/test-channel-contract.py`。
   - **改协议 / Bridge / 补丁 / 文案 / 指南**：按 **§4** 执行双端对齐与对应生成链；绝不手改生成物。
4. **完工反哺与护栏**：跑通 §3 对应最小验证；若改动顶层目录、核心入口、通道归属或新增/合并 `docs/design/` 文档，同步更新本文对应行，并运行 `python3 tooling/check_docs_hygiene.py`。

## 0. 一页全景

```mermaid
flowchart TB
    subgraph Shared["Flutter 共享层 (app/lib + packages/)"]
        Entry["启动与三模式外壳: main.dart -> app.dart -> RootGate -> ModeHome/ModeLaunch (工作 / 伙伴 / 酒馆)"]
        UI["界面层: app/lib/ui/ (按功能域分目录) · app/lib/ui/fx/ 着色器动效 · app/lib/ui/theme/ 设计系统"]
        Domain["状态与领域层: state/ · companion/ · tavern/ · plugins/ · speech/ · whale_island/ · ui_config/"]
        Pkgs["纯 Dart 包: dsh_client (RPC/Mux/Transcript) · dsh_remote (SSH/Relay/WebRTC/Noise) · dsh_tavern · dartssh2"]
        Entry --> UI --> Domain --> Pkgs
    end

    subgraph Channels["平台通道边界 (dsh/* MethodChannel / EventChannel，按平台能力降级)"]
        Ch["runtime · phone · speech/voice · companion* · files/media · notify · pet_overlay · islands · links/share · update · guest/ohos*"]
    end

    subgraph Hosts["三端原生宿主"]
        Android["Android (Kotlin, app/android/): DshFlutterEngine + MainActivity · PRoot/direct/tawcroot · 无障碍/Shizuku/ADB · APK 自更新"]
        iOS["iOS (Swift, app/ios/): AppDelegate + DshPlugin + EngineChannel · 同进程 NodeMobile · 可选 iSH · CoreDevice/XCTest · WidgetKit"]
        OHOS["HarmonyOS (ArkTS, app/ohos/): EntryAbility + libdsh_host.so · 同进程 Node --jitless · 虚拟进程/TinyEMU · 系统操作 · Form 卡片"]
    end

    subgraph Runtime["DSH 引擎运行时 (本机 127.0.0.1 或远程 Host)"]
        DSH["上游 DSH 引擎 (runtime/locks) + runtime/patches/ (series + pins.json targetSets)"]
        Bridge["dsh-go-bridge (/dsh-go/v1/*): 插件协议 · 配置 · 安全删会话 · 伙伴 · 语音 · 用量"]
        Media["dsh-media (runtime/media/dsh-media/): 捆绑媒体生成插件"]
        DSH --- Bridge
        DSH --- Media
    end

    subgraph Cloud["云端与外部生态"]
        Worker["Cloudflare Worker (services/share-worker/): 托管分享 · 下载/Beta · 市场/工坊 · 伴侣盲信箱/海洋脉冲 · 鲸屿认领 · 统计"]
        Eco["Remote Relay/TURN · 插件市场 (market/) · 官网 (site/) · Discourse 论坛 (infra/forum/)"]
    end

    Domain <--> Ch
    Ch <--> Android
    Ch <--> iOS
    Ch <--> OHOS
    Android -->|启动独立进程| Runtime
    iOS -->|同进程 NodeMobile| Runtime
    OHOS -->|同进程 N-API Node| Runtime
    Pkgs <-->|"HTTP+WS /api/* & /dsh-go/v1/* (直连 / SSH / Noise 隧道)"| Runtime
    Domain <-->|HTTPS| Worker
    Pkgs <-->|信令与中继| Eco
```

### 三端原生架构对照

| 维度 | Android（Kotlin） | iOS（Swift / SPM） | HarmonyOS（ArkTS / oh-flutter） |
|---|---|---|---|
| **宿主入口** | `app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/DshFlutterEngine.kt`（单例引擎与插件注册）+ `MainActivity.kt` | `app/ios/Runner/AppDelegate.swift` + `app/ios/Runner/DshPlugin.swift` | `app/ohos/entry/src/main/ets/entryability/EntryAbility.ets` |
| **本机引擎** | PRoot / direct / tawcroot 运行 Ubuntu rootfs + Node（`runtime/build-runtime.sh`） | 同进程 NodeMobile（`--jitless`）+ `tooling/ios/specialize-runtime.py`；可选 `DshGuest.framework`（iSH Linux） | 同进程 N-API `libdsh_host.so` → `libnode.so`（`--jitless`）+ `runtime/ohos/process/` 虚拟进程；可选 TinyEMU Linux |
| **手机操控** | `PhoneGuest.kt` 注入 MCP → `PhoneCore`/`SafetyGate` → `a11y/`（无障碍+OCR）/ `background/`（Shizuku/ADB）/ `shell/` | `runtime/ios/phone/` → `IOSPhoneBridge`/`IOSPhoneTaskConsent` → CoreDevice / 签名 `PhoneRunner/`（XCTest）；内置浏览器与系统工具 | `app/ohos/entry/src/main/ets/phone/` 系统操作（应用/系统页/提醒/剪贴板），无跨 App 读屏与悬浮窗 |
| **系统外设与更新** | 悬浮桌宠、桌面小组件、通知监听、常驻保活、APK 自更新（`dsh/update`） | WidgetKit 伙伴卡/灵动岛、可选宠物 PiP、Siri 快捷指令；无 APK 式自更新 | `CompanionFormAbility` 桌面卡片、HMS 分享、系统流式字幕；Dart AOT 由 macOS Actions 编译，Linux 打 HAP |
| **权威参考** | `app/android/app/build.gradle.kts` | [`app/ios/README.md`](../app/ios/README.md)、[`tooling/ios/CHANNEL_COVERAGE.md`](../tooling/ios/CHANNEL_COVERAGE.md) | [`app/ohos/README.md`](../app/ohos/README.md)、[`docs/design/harmonyos/README.md`](design/harmonyos/README.md) |

> 工具链版本以事实源为准：Flutter/Node/Gradle 见 `.github/workflows/ci.yml`，Dart SDK 见 `app/pubspec.yaml`，Riverpod 全手写 `Notifier`/`AsyncNotifier`（无 codegen），OHOS Node 版本见 `runtime/ohos/node-version.json`，上游 DSH 版本见 `runtime/build-runtime.sh` 与 `runtime/locks/`。

## 1. 仓库顶层地图

| 路径 | 职责 | 关键入口 |
|---|---|---|
| `app/lib/` | Flutter 共享界面、状态与业务领域（Dart） | `app/lib/main.dart`、`app/lib/app.dart`、`app/lib/ui/`、`app/lib/state/` |
| `app/android/` | Android Kotlin 原生宿主、PRoot/引擎管理、手机操控、自更新 | `app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/DshFlutterEngine.kt`、`app/android/app/build.gradle.kts` |
| `app/ios/` | iOS Swift 宿主（SPM）、同进程 NodeMobile、PhoneRunner、WidgetKit | `app/ios/Runner/AppDelegate.swift`、`app/ios/Runner/DshPlugin.swift`、`app/ios/Runner/EngineChannel.swift` |
| `app/ohos/` | 鸿蒙 ArkTS 宿主工程、C++ N-API 宿主与桌面卡片（Android 不读） | `app/ohos/entry/src/main/ets/entryability/EntryAbility.ets`、`app/ohos/entry/src/main/cpp/` |
| `packages/dsh_client/` | 纯 Dart DSH Web API 客户端（连接/RPC/mux/事件/各域 API/Transcript） | `packages/dsh_client/lib/dsh_client.dart` |
| `packages/dsh_remote/` | 远程传输栈（账号、Relay WS、WebRTC、Noise IK、`RemoteTunnelCarrier`、备份、远程 WebUI） | `packages/dsh_remote/lib/dsh_remote.dart` |
| `packages/dsh_tavern/` | SillyTavern 兼容纯 Dart 酒馆引擎（角色卡/世界书/宏/正则；AGPL 上游见 `THIRD_PARTY_NOTICES.md`） | `packages/dsh_tavern/lib/dsh_tavern.dart` |
| `packages/dartssh2/` | vendored SSH 客户端与压缩补丁 | `packages/dartssh2/VENDORED.md` |
| `runtime/` | DSH 运行时构建、锁定依赖、直启/引导、tawcroot、补丁测试 | `runtime/build-runtime.sh`、`runtime/lib/rtbuild.py`、`runtime/locks/`、`runtime/tawcroot/` |
| `runtime/patches/` | 上游 DSH 补丁链（唯一应用顺序 + 双哈希锁 + 平台集合） | `runtime/patches/series`、`runtime/patches/pins.json` |
| `runtime/bridge/dsh-go-bridge/` | App ↔ 引擎 HTTP/WS 桥（`/dsh-go/v1/*`）与预设注入 | `runtime/bridge/dsh-go-bridge/lib/index.js`、`runtime/bridge/dsh-go-bridge/cordis.patch.yml` |
| `runtime/media/dsh-media/` | 捆绑的 Cordis 媒体生成插件（图/视频模型目录与适配器） | `runtime/media/dsh-media/package.json`、`runtime/media/dsh-media/data/models.json` |
| `runtime/ios/` | iOS 特化运行时（NodeHost C++、手机/浏览器/系统工具、可选 iSH guest、ImageIO 适配） | `runtime/ios/host/`、`runtime/ios/phone/`、`runtime/ios/guest/` |
| `runtime/ohos/` | 鸿蒙专属本机运行时（Node 宿主、虚拟进程、生命周期、组成器、TinyEMU Linux） | `runtime/ohos/README.md`、`runtime/ohos/package/compose-runtime.py`、`runtime/ohos/preload.mjs` |
| `sdk/plugin-kit/` | 原生插件作者 SDK（schema、校验器、视图解析 JS 孪生、测试宿主、技能真源） | `sdk/plugin-kit/bin/check.mjs`、`sdk/plugin-kit/schema/` |
| `examples/plugins/` | 原生插件示例包与 `e2e/` 宿主端到端测试 | `examples/plugins/e2e/host-e2e.mjs` |
| `services/share-worker/` | Cloudflare Worker：托管分享、下载/Beta、市场/工坊、伴侣盲信箱/海洋脉冲、鲸屿认领、统计 | `services/share-worker/src/index.ts`、`services/share-worker/README.md` |
| `market/` | 官方插件市场目录源码、Schema 审核与索引构建 | `market/scripts/check.mjs`、`market/schema/plugin.schema.json` |
| `site/` | 官网与托管分享页静态站 | `site/home/`、`site/share/` |
| `infra/forum/` | Discourse 社区部署配置与主题 | `infra/forum/containers/app.yml` |
| `tooling/` | 跨端打包、热重载、发布、三端门禁、鲸屿 3D 构建、文档检查与手机评测工具 | `tooling/build-apk.sh`、`tooling/dev-run.sh`、`tooling/ios/`、`tooling/ohos/`、`tooling/whale-island/` |
| `docs/` | 架构地图（本文）、设计规范、用户指南、插件/宠物/Live2D 指南、发版说明 | `docs/architecture.md`、`docs/release.md`（详见 §5） |
| `.github/workflows/` | 通用 CI、三端构建、发布与门禁工作流 | `.github/workflows/ci.yml`、`.github/workflows/pr-gate.yml` |
| `.agents/skills/` | 内部流程技能（`pr` / `review` / `audit` / `bug` / `vuln-check` / `flutter-motion`） | `.agents/skills/review/SKILL.md` |

## 2. 六条核心数据流与事实源

### 2.1 启动链、三模式外壳与平台通道分组

```text
app/lib/main.dart (帧探针 -> 并行加载语言/LaunchController/LocalPaths -> Feel.load -> 注册许可与 tavernPageLink -> 唯一 ProviderScope)
  -> app/lib/app.dart (唯一 MaterialApp; _themesFor 缓存 7 键; 首帧后预热 DistortionWave/MetalShader)
  -> app/lib/ui/shell/root_gate.dart (initialOnboardingStep() 单一判据: 本机并行解压 / 远程主机 / 酒馆零运行时)
  -> app/lib/ui/web/mode_home.dart + app/lib/ui/modes/mode_switch.dart (ModeLaunch 三模式: 工作 / 伙伴 / 酒馆)
       ├─ 工作默认首页: HomeShell (ChatScreen + SessionsDrawer + QuickPanel + SystemEntryHost/LinkHost) 或 WebHome (官方 Web)
       └─ 伙伴 / 酒馆: 通过 DistortionWaveRoute 推在首页之上，返回总是落回工作首页
```

- 路由为分散式（页面自行 `Navigator.of(context).push`，转场走 `app/lib/ui/theme/page_transitions.dart`），仅深链（`app/lib/links/page_links.dart`）、设置索引（`app/lib/ui/settings/index/spots.dart`）和功能目录（`app/lib/ui/features/feature_catalog.dart`）有集中表。
- **平台通道按域分组**（完整覆盖与未实现降级见 `tooling/ios/CHANNEL_COVERAGE.md` 和 `app/ohos/README.md`）：
  - **核心跨端**：`dsh/runtime`（+ `/events`）、`dsh/app`、`dsh/files`、`dsh/media`、`dsh/native-files`、`dsh/native-media`（+ `/events`）、`dsh/notify`（+ `/actions`、`/taps`）、`dsh/links`、`dsh/share`、`dsh/shortcuts`、`dsh/launch`、`dsh/launch_clip`、`dsh/launcher_icon`、`dsh/islands`、`dsh/performance`（+ `/events`）、`dsh/diagnostics`、`dsh/usage`、`dsh/voice`（+ `/events`）、`dsh/speech`、`dsh/companion_voice`、`dsh/companion_widget`。
  - **Android 专有/特权**：`dsh/phone`（+ `/events`、`/preview`、`/operator`、`/trace`）、`dsh/update`、`dsh/pet_overlay`（iOS 仅支持 PiP 子集）、`dsh/dynamic_color`、`dsh/companion`、`dsh/companion/always_on`、`dsh/companion_embeddings`、`dsh/companion_maps`、`dsh/companion_reminders`、`dsh/companion_screen/state`、`dsh/feel`（iOS 亦有）、`dsh/media_video`（OHOS 亦有）、`dsh/picture_shortcut`（OHOS 亦有）、`dsh/web-files`（OHOS 亦有），以及 `io.github.ccch1mneyyy.dsh_app/remote_background`。
  - **iOS 专有**：`dsh/guest`（+ `/events`）、`dsh/phone_link`（+ `/events`）、`dsh/startup`（以及 `dsh/phone` 子集）。
  - **HarmonyOS 专有**：`dsh/attachment-files`、`dsh/authorized-workspaces`、`dsh/paste`、`dsh/secrets`、`dsh/streaming_asr`。

### 2.2 统一连接装配与对话事件流

```mermaid
flowchart LR
    Host["hosts_state.dart (ActiveHostController)"] --> Conn["connection_state.dart (_connectionForHost)"]
    Conn -->|本机| Local["127.0.0.1 token -> cookie (DshHttpCarrier)"]
    Conn -->|SSH| SSH["dartssh2 本地转发 (DshHttpCarrier)"]
    Conn -->|Relay| Relay["dsh_remote: Relay WS + WebRTC + Noise IK (RemoteTunnelCarrier)"]
    Local & SSH & Relay --> Carrier["统一 DshCarrier -> DshClient"]
    Carrier -->|POST /api/session/prompt| RPC["DshRpc (unary)"]
    Carrier -->|WS /api/remote.mux $events| Mux["DshMux -> watch() -> ChatTranscript -> ChatState -> ChatRowsCache"]
```

### 2.3 六条贯穿主线与不可破契约

1. **对话流**：UI → `app/lib/state/chat_state.dart`（`autoDispose.family(sessionId)`）→ `DshClient.prompt`（`POST /api/session/prompt`）；下行由引擎 `$events` 经 `DshMux`（首帧必为 `ready`）→ `DshClient.watch()` → `ChatTranscript.apply()` → `ChatState` → `ChatList` + `ChatRowsCache`。
   - *不变量*：业务错误走 HTTP 200 + `result.ok:false`（区分 `DshRemoteException` 与管道故障 `DshCarrierRefusedException`）；每世代先快照、durable 事件 `seq` 严格连续；审批/提问经 `$events/result` 应答并按 `eventId` 去重，发送结果未知重发复用 `requestId`。**流式性能红线**：`ChatScreen.build` 仅 watch 单个 `select` 元组，全量 `ChatState` 仅在 `ChatList.build` watch；`ChatRowsCache` 仅 draft 变化不清 `_built`；抽屉滑动时聊天不得重建。
2. **原生插件流**：宿主插件按 `sdk/plugin-kit` 契约注册 → `runtime/bridge/dsh-go-bridge/lib/index.js` 暴露 `/dsh-go/v1/{capabilities,inventory,occupancy,contributions,views,invoke,assets,stream,media,files,plugin-config}`（统一错误 `{error:{code,message}}`，未知路由 404 `route-not-found` 作为旧桥降级判据）→ `app/lib/plugins/native/` 与 `app/lib/plugins/seams/`（`cordis` / `dsh_ui_panel` / `pet` / `schema_config` 适配器 + `seat_planner`）→ 渲染于 `app/lib/ui/chat/dsh_ui/` 及 `app/lib/ui/plugins/`（含 `islands/` WebView 沙箱）。
   - *`ui.json` 现状*：`app/lib/ui_config/` 解析完整，当前主要消费点为 `theme.mode`、`composer.quickActions`、`hide.pluginCapsule`、`plugins.seats`（改 parser 前先搜 provider 消费者；`app/assets/skills/dsh-go-ui/schema.json` 须与 `app/lib/ui_config/ui_config_schema.dart` 同步）。
3. **手机操控流**：引擎发出 MCP 工具调用 → 三端分叉执行并按任务所有者结算，**失败结果不自动跨路线重放**：
   - Android：`PhoneGuest.kt` 写入 `/opt/dsh-app/phone/{relay.cjs,phone.patch.yml}` 挂载 MCP → `McpServer`/`PhonePlugin`（`dsh/phone`）→ `PhoneCore`/`PhoneTasks` → **`SafetyGate`（最终审批门）** → `a11y/`（无障碍+OCR+浮层）/ `background/`（Shizuku/ADB 虚拟屏）/ `shell/`。
   - iOS：`runtime/ios/phone/`（+ `browser/`、`system/`）→ `IOSPhoneBridge`/`IOSPhoneRunner` + `IOSPhoneTaskConsent`（首次前台授权最长 30 分钟；离屏尝试 iOS 26 `ContinuedRun`）→ CoreDevice 或签名独立 `PhoneRunner/`（XCTest）。
   - HarmonyOS：`app/ohos/entry/src/main/ets/phone/` 系统操作（应用/系统页/提醒/剪贴板），无跨 App 读屏。
4. **伙伴 / 门廊社交 / 鲸屿流**：`app/lib/ui/companion/` + `app/lib/ui/whale_island/` → `app/lib/state/companion_agent_state.dart` + `app/lib/companion/`（代理、记忆/本地 ONNX 向量、通知留意、常驻、提醒、地图、屏幕观察、`social/` 门廊串门）+ `app/lib/whale_island/`（3D 盒庭离线本地服务）↔ Bridge `/dsh-go/v1/companion/*`（状态/事件/记忆/召回/signals/tasks/prompt-context/restore-model/phone-memory/screen-lines/usage/session-tools/auxiliary/lookup）↔ `services/share-worker`（`/api/fish/v1/*` 盲信箱、`/f` 配对页、`/api/ocean/v1/pulse` 海洋脉冲、`/api/island/*` 鲸屿认领）↔ 三端桌面卡片/小组件。
5. **多主机与远程传输流**：`app/lib/state/hosts_state.dart` + `app/lib/state/connection_state.dart` 统一收口到 `activeConnectionProvider`；Relay 业务端点受 `harnessRemoteAllowlist` 约束。另有两条不经业务白名单的独立 Noise RPC 旁路：对话备份 `RemoteSessionTransfer`（`session.transfer.*` + `app/lib/remote/session_backup/backup_store.dart` 加密落盘）与远程网页版 `RemoteDshWeb`（`dsh.web.open/close` + `app/lib/ui/remote/remote_web/` 同源换票，票据禁入 URL/日志/持久化）。
6. **语音 / 媒体 & 本地引擎生命周期**：
   - 语音：`app/lib/ui/speech/` + `app/lib/ui/chat/voice/` → `app/lib/speech/` + `app/lib/voice/` + `app/lib/state/streaming_asr_state.dart` ↔ 原生 `dsh/voice`、`dsh/speech`（OHOS 另有 `dsh/streaming_asr`）与 Bridge `/dsh-go/v1/speech/{tts,asr}`。
   - 媒体生成：`runtime/media/dsh-media/` ↔ `app/lib/state/media_generation.dart`。
   - **本地引擎唯一事实源在原生层**（Android `RuntimeController.kt` / iOS `EngineChannel.swift` / OHOS `RuntimeController.ets`）；Dart `app/lib/runtime/runtime_state.dart` 仅镜像 `dsh/runtime/events`。Android 分层升级由 `RuntimeInstaller.kt` + `EngineUpgrade.kt`（`ENGINE_PATHS` 须与 `runtime/lib/rtbuild.py` 一致）事务替换引擎层并保留用户 `/root`。

### 2.4 引擎桥路由家族（`/dsh-go/v1/*`）

> 统一分派入口在 `runtime/bridge/dsh-go-bridge/lib/index.js`（同时声明 `CAPABILITIES`）；完整字段与错误码契约见 [`docs/design/bridge-contract.md`](design/bridge-contract.md)。

| 路由家族 | 桥接实现入口 | 客户端 / App 消费入口 |
|---|---|---|
| `/capabilities` `/inventory` `/occupancy` | `runtime/bridge/dsh-go-bridge/lib/index.js` | `packages/dsh_client/lib/src/dsh_go_api.dart`、`packages/dsh_client/lib/src/client_inventory_api.dart` |
| `/contributions` `/views` `/invoke` `/assets` + WS `/stream` `/media` `/files` | `runtime/bridge/dsh-go-bridge/lib/native/routes.js`、`runtime/bridge/dsh-go-bridge/lib/native/core.js` | `app/lib/plugins/native/native_state.dart`、`app/lib/state/plugins_state.dart` |
| `/plugin-config`（及子路径） | `runtime/bridge/dsh-go-bridge/lib/plugin-config.js` | `packages/dsh_client/lib/src/plugin_config_api.dart`、`app/lib/state/plugin_config/plugin_config_state.dart` |
| `/sessions/deletion` `/sessions/delete` | `runtime/bridge/dsh-go-bridge/lib/session-deletion.js` | `packages/dsh_client/lib/src/session_deletion_api.dart`、`app/lib/state/session_deletion_state.dart` |
| `/speech` `/speech/tts` `/speech/asr` | `runtime/bridge/dsh-go-bridge/lib/speech.js` | `packages/dsh_client/lib/src/speech_api.dart`、`app/lib/speech/` |
| `/companion`（记忆/召回/signals/tasks/prompt-context/screen-lines/usage/session-tools/auxiliary/lookup） | `runtime/bridge/dsh-go-bridge/lib/companion/routes.js`、`runtime/bridge/dsh-go-bridge/lib/companion/task-routes.js` | `packages/dsh_client/lib/src/companion_api.dart`、`app/lib/companion/` |
| `/usage/collect`（POST，仅 loopback） | `runtime/bridge/dsh-go-bridge/lib/usage.js` | `app/lib/usage/usage_stats.dart` |

## 3. 按功能找文件 & 改法速查矩阵

| 功能垂线 | UI 入口 | State / 核心逻辑 | Client / Bridge / 原生 / 云端 | 关键契约 / 生成脚本 | 最小验证命令 |
|---|---|---|---|---|---|
| **外壳、三模式与深链** | `app/lib/ui/shell/root_gate.dart`、`app/lib/ui/shell/home_shell.dart`、`app/lib/ui/modes/mode_switch.dart`、`app/lib/ui/features/feature_catalog.dart`、`app/lib/ui/settings/slim_mode_section.dart`、`app/lib/ui/onboarding/slim_step.dart` | `app/lib/main.dart`、`app/lib/app.dart`、`app/lib/state/app_mode_state.dart`、`app/lib/state/ui_mode_state.dart`、`app/lib/state/slim_mode_state.dart`、`app/lib/links/page_links.dart`、`app/lib/ui_config/` | `dsh/app`、`dsh/links`、`dsh/shortcuts` | 新页用 `AppPage`；守 `app/test/arch/import_direction_test.dart` 与 `app/test/ui_config/schema_sync_test.dart` | `(cd app && flutter test test/arch/ test/ui_config/schema_sync_test.dart)` |
| **对话页与流式渲染** | `app/lib/ui/chat/chat_screen.dart`、`app/lib/ui/chat/chat_list.dart`、`app/lib/ui/chat/chat_rows.dart`、`app/lib/ui/chat/chat_rows_cache.dart`、`app/lib/ui/chat/render/` | `app/lib/state/chat_state.dart`、`app/lib/state/reply_versions_state.dart`、`app/lib/state/cot_translation_state.dart` | `packages/dsh_client/lib/src/session_api.dart`、`packages/dsh_client/lib/src/messages_api.dart`、`packages/dsh_client/lib/src/transcript.dart`、`packages/dsh_client/lib/src/mux.dart` | 守 §2.3 流式性能契约；改行模型必跑 chat 行缓存与几何回归 | `(cd app && flutter test test/chat/chat_rows_test.dart test/chat/chat_rows_cache_test.dart test/chat/stream_geometry_test.dart)` |
| **会话列表、搜索与安全删除** | `app/lib/ui/shell/sessions_drawer.dart`、`app/lib/ui/shell/session_search_page.dart`、`app/lib/ui/session/`、`app/lib/ui/replay/` | `app/lib/state/sessions_state.dart`、`app/lib/state/session_deletion_state.dart`、`app/lib/state/session_export.dart`、`app/lib/state/session_search.dart` | `packages/dsh_client/lib/src/session_deletion_api.dart`、`runtime/bridge/dsh-go-bridge/lib/session-deletion.js`、`runtime/patches/zzzzzz-session-deletion.diff` | 删除前必先读 `/sessions/deletion` `supported:true`；禁改 `zzzzzz-session-deletion.diff` 文件名 | `node --test runtime/tests/*deletion*.test.mjs` + `(cd packages/dsh_client && dart test)` |
| **模型、供应商与引擎配置** | `app/lib/ui/providers/providers_page.dart`、`app/lib/ui/engine_settings/`、`app/lib/ui/settings/index/spots.dart`、`app/lib/ui/access/`、`app/lib/ui/account/` | `app/lib/state/providers_state.dart`、`app/lib/state/models_state.dart`、`app/lib/state/engine_settings_state.dart`、`app/lib/state/settings_state.dart`、`app/lib/state/provider_keys.dart` | `packages/dsh_client/lib/src/providers_api.dart`、`packages/dsh_client/lib/src/engine_settings_api.dart`、`runtime/provider-discovery/` | 密钥只走安全存储；设置标题与入口单一源在 `spots.dart` + `app/lib/ui/settings/index/settings_pages.dart` | `(cd app && flutter test test/settings/ test/providers/)` |
| **本地引擎与三端生命周期** | `app/lib/ui/engine/engine_screen.dart`、`app/lib/ui/onboarding/`、`app/lib/ui/safe_mode/` | `app/lib/runtime/runtime_state.dart`、`app/lib/runtime/runtime_bridge.dart`、`app/lib/runtime/local_paths.dart`、`app/lib/state/engine_control.dart`、`app/lib/state/android_features.dart` | `app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/runtime/` + `runtime/build-runtime.sh`；`app/ios/Runner/EngineChannel.swift` + `runtime/ios/`；`app/ohos/entry/src/main/ets/runtime/` + `runtime/ohos/` | 新补丁必入 `runtime/patches/pins.json` `targetSets`；OHOS 不得改 Android 字节 | `python3 -I runtime/tests/test_patch_dsh.py`；OHOS `tooling/ohos/check-arkts.sh` / `tooling/ohos/run-gates.sh`；iOS `python3 -B tooling/ios/test-channel-contract.py` |
| **远程主机、备份与远程 WebUI** | `app/lib/ui/remote/remote_screen.dart`、`app/lib/ui/remote/session_backup_page.dart`、`app/lib/ui/remote/remote_web/`、`app/lib/ui/web/dsh_web_launcher.dart` | `app/lib/state/hosts_state.dart`、`app/lib/state/connection_state.dart`、`app/lib/state/session_backup_state.dart`、`app/lib/state/remote_web_state.dart`、`app/lib/remote/` | `packages/dsh_remote/`、`packages/dartssh2/`、`app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/remote/`、`app/ohos/entry/src/main/ets/plugins/RemoteBackgroundPlugin.ets` | 新增远程端点先核 `harnessRemoteAllowlist`；访问票据禁落盘/禁进 URL | `(cd packages/dsh_remote && dart test)` + `(cd app && flutter test test/remote/ test/remote_web/)` |
| **手机操控与系统操作** | `app/lib/ui/phone/phone_control_screen.dart`、`app/lib/ui/phone/system_actions_page.dart`、`app/lib/ui/phone/dnd_mode_page.dart` | `app/lib/state/phone_state.dart`、`app/lib/state/phone_skills_state.dart`、`app/lib/state/phone_operator_state.dart`、`app/lib/phone/` | `app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/phone/`；`app/ios/Runner/IOSPhoneRunner.swift` + `app/ios/PhoneRunner/` + `runtime/ios/phone/`；`app/ohos/entry/src/main/ets/phone/` | 必须过 `SafetyGate`/任务授权；桌面单测不可替代真机 | `(cd app && flutter test test/phone/)` + `(cd app/android && gradle :app:testArm64DebugUnitTest)` + 真机验收 |
| **原生插件协议、座位与市场** | `app/lib/ui/plugins/plugins_screen.dart`、`app/lib/ui/plugins/market_tab.dart`、`app/lib/ui/plugins/engagement_widgets.dart`、`app/lib/ui/plugins/islands/`、`app/lib/ui/plugins/seats/`、`app/lib/ui/chat/dsh_ui/dsh_ui.dart`、`app/lib/ui/cordis/` | `app/lib/state/plugins_state.dart`、`app/lib/state/plugins/`、`app/lib/state/market_stats.dart`、`app/lib/state/plugin_config/`、`app/lib/plugins/native/`、`app/lib/plugins/seams/` | `runtime/bridge/dsh-go-bridge/lib/native/`、`runtime/bridge/dsh-go-bridge/lib/plugin-config.js`、`sdk/plugin-kit/`、`market/`、`services/share-worker/src/market.ts` | 改 SDK/桥/视图后跑 §4 完整生成链；`sdk/plugin-kit` 同步 `app/assets/skills/dsh-go-plugin/` | `(cd sdk/plugin-kit && npm test)` + `node --test runtime/tests/*native*.test.mjs` + `(cd market && npm test)` |
| **伙伴小屋、记忆、通知与小组件** | `app/lib/ui/companion/companion_page.dart`、`app/lib/ui/companion/companion_memory_page.dart`、`app/lib/ui/companion/companion_notices_page.dart`、`app/lib/ui/companion/companion_tasks_page.dart` | `app/lib/state/companion_agent_state.dart`、`app/lib/companion/` | `packages/dsh_client/lib/src/companion_api.dart`、`runtime/bridge/dsh-go-bridge/lib/companion/`、`runtime/bridge/dsh-go-bridge/cordis.patch.yml`、`app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/companion/`、`app/ios/CompanionWidget/`、`app/ohos/entry/src/main/ets/companion/` | `cordis.patch.yml` `# --- shared rows ---` 缩进与切分标记禁动；iOS 小组件仅读专用 Keychain 快照 | `node --test runtime/tests/*companion*.test.mjs` + `(cd app && flutter test test/companion/)` |
| **伙伴门廊社交与鲸屿 3D** | `app/lib/ui/companion/social/porch_page.dart`、`app/lib/ui/whale_island/whale_island_poster.dart` | `app/lib/companion/social/`、`app/lib/whale_island/`、`app/lib/links/social_invite_links.dart` | `services/share-worker/src/blind-mailbox.ts`、`services/share-worker/src/ocean-pulse.ts`、`services/share-worker/src/whale-island.ts`、`tooling/whale-island/` | 盲信箱/端到端签名不泄露主机凭据；鲸屿字体由 `app/tool/make_whale_island_fonts.py` 生成 | `(cd services/share-worker && npm test)` + `(cd app && flutter test test/companion/ test/whale_island/)` |
| **酒馆 Roleplay（Tavern）** | `app/lib/ui/tavern/tavern_home_page.dart`、`app/lib/ui/tavern/tavern_chat_page.dart` | `app/lib/tavern/` | `packages/dsh_tavern/` | 零本机运行时可独立工作；宿主契约见 `packages/dsh_tavern/docs/SPRESET-HOST.md` | `(cd packages/dsh_tavern && dart test)` + `(cd app && flutter test test/tavern/)` |
| **Bot 与定时自动化** | `app/lib/ui/bots/bots_page.dart`、`app/lib/ui/features/schedules_page.dart`、`app/lib/ui/features/schedule_editor/` | `app/lib/state/bots_state.dart`、`app/lib/state/schedule_editor_state.dart` | `packages/dsh_client/lib/src/dsbot_api.dart`、`packages/dsh_client/lib/src/schedule_list_api.dart` | 定时调度鉴权与 RRULE 规则由引擎补丁守卫 | `(cd app && flutter test test/bots/)` + `node --test runtime/tests/*schedule*.test.mjs` |
| **子代理团队、工作区与终端** | `app/lib/ui/agents/team_page.dart`、`app/lib/ui/workspace/workspaces_page.dart`、`app/lib/ui/terminal/terminal_page.dart`、`app/lib/ui/features/jobs_page.dart` | `app/lib/state/agents_state.dart`、`app/lib/state/workspaces_state.dart`、`app/lib/state/workspace_state.dart`、`app/lib/state/terminal_state.dart` | `packages/dsh_client/lib/src/agents_api.dart`、`packages/dsh_client/lib/src/workspaces_api.dart`、`packages/dsh_client/lib/src/terminal_api.dart`、`app/ohos/entry/src/main/ets/plugins/AuthorizedWorkspacesPlugin.ets` | `xterm` 在 OHOS 经 `tooling/ohos/vendor_platform_switches.py` 适配 | `(cd app && flutter test test/agents/ test/terminal/ test/workspace/)` |
| **语音输入、实时通话与朗读** | `app/lib/ui/speech/voice_call_page.dart`、`app/lib/ui/chat/voice/` | `app/lib/speech/`、`app/lib/voice/`、`app/lib/state/voice_state.dart`、`app/lib/state/streaming_asr_state.dart` | `packages/dsh_client/lib/src/speech_api.dart`、`runtime/bridge/dsh-go-bridge/lib/speech.js`、`app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/speech/`、`app/ios/Runner/VoiceChannel.swift`、`app/ohos/entry/src/main/ets/plugins/SpeechPlugin.ets` | 核对 `tooling/ios/CHANNEL_COVERAGE.md`；音频焦点由各端原生协调器管理 | `python3 -B tooling/ios/test-channel-contract.py` + `node --test runtime/tests/bridge-speech.test.mjs` + `(cd app && flutter test test/speech/ test/voice/)` |
| **创意工坊、主题包、特效与桌宠** | `app/lib/ui/workshop/workshop_screen.dart`、`app/lib/ui/workshop/workshop_theme_preview_sheet.dart`、`app/lib/ui/pets/pet_settings_page.dart`、`app/lib/ui/fx/`、`app/lib/ui/theme/`、`app/lib/ui/wallpaper/` | `app/lib/workshop/`、`app/lib/state/market_stats.dart`、`app/lib/themes/`、`app/lib/pets/`、`app/lib/feel/`、`app/lib/state/appearance_state.dart` | `services/share-worker/src/workshop.ts`、`services/share-worker/src/pet-market.ts`、`app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/pet/`、`app/ios/Runner/PetOverlay/`、`app/shaders/fx/` | 主题缓存键见 `app/lib/app.dart`；动效遵 `.agents/skills/flutter-motion/SKILL.md`；打包脚本 `app/tool/make_pet_pack.py` | `(cd app && flutter test test/workshop/ test/pets/ test/theme/ test/fx/)` |
| **媒体生成与文件/附件预览** | `app/lib/ui/files/files_page.dart`、`app/lib/ui/chat/widgets/` | `app/lib/state/media_generation.dart`、`app/lib/state/media_catalog.dart`、`app/lib/state/attachments.dart`、`app/lib/media/` | `runtime/media/dsh-media/`、`packages/dsh_client/lib/src/files_api.dart`、`app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/files/`、`app/ios/Runner/DshPlugin.swift`、`app/ohos/entry/src/main/ets/plugins/FilesMediaPlugin.ets` | 媒体目录契约见 `runtime/media/dsh-media/README.md`；iOS 无内置视频纹理预览 | `(cd runtime/media/dsh-media && npm test)` + `(cd app && flutter test test/media/ test/files/)` |
| **分享、论坛与匿名统计** | `app/lib/ui/share/`、`app/lib/ui/share_code/`、`app/lib/ui/share_hosted/`、`app/lib/ui/forum/forum_home_page.dart`、`app/lib/ui/community/` | `app/lib/share_code/conversation_redact.dart`、`app/lib/share_hosted/hosted_client.dart`、`app/lib/forum/`、`app/lib/usage/`、`app/lib/diagnostics/` | `services/share-worker/src/index.ts`、`runtime/bridge/dsh-go-bridge/lib/usage.js`、`infra/forum/` | 导出前必经脱敏打码；托管链接端到端加密（密钥仅在 `#k=`） | `(cd services/share-worker && npm test)` + `(cd app && flutter test test/share/ test/share_code/ test/share_hosted/ test/usage/)` |
| **自更新、打包构建与 CI** | `app/lib/ui/update/update_sheet.dart`、`app/lib/ui/update/update_launch_check.dart` | `app/lib/state/update_state.dart`、`app/lib/update/` | `app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/update/`、`tooling/build-apk.sh`、`tooling/dev-run.sh`、`tooling/ios/prepare-engine.sh`、`tooling/ohos/`、`.github/workflows/` | Android `targetSdk=28` + `useLegacyPackaging=true`；iOS 不复用 APK 安装器 | `python3 -m unittest discover -s tooling -p 'test_*.py'` + `(cd app && flutter test test/update/)` + 看 `CI OK` |
| **多语言文案与用户指南** | 全局 `context.l10n` / `appL10n` | `app/lib/l10n/parts/` → `app/lib/l10n/gen/` | `docs/guide/`（含 `docs/guide/harmony/`）→ `app/assets/skills/dsh-go-guide/` | 中英与鸿蒙同步；严禁手改生成物 | `python3 app/tool/l10n_merge.py --check && python3 app/tool/guide_sync.py --check` |

## 4. 架构护栏、生成链与 CI 分工

### 4.1 六条架构硬护栏

1. **状态单一 Owner 与语言/主题约束**：全局跨页状态一律放在 `app/lib/state/`，UI 仅通过 `ref.read(x.notifier).method()` 修改，不在 `ui/` 新造跨页状态。`appL10n` 非 `InheritedWidget`，widget 内优先用 `context.l10n`，不得在 `initState`/const 中缓存；新增主题维度须同步扩 `app/lib/app.dart` 的 `_themesFor` 缓存键。
2. **`ui/` 依赖方向棘轮**：`app/lib/ui/` 可 import 任意目录；**`ui/` 以外禁止 import `ui/`**（`app/lib/main.dart` 与 `app/lib/app.dart` 除外）。`app/test/arch/import_direction_test.dart` 维护只减不增的历史白名单，查看当前边运行 `cd app && dart run tool/import_graph.dart --edges`。
3. **生成物禁手改与按序生成链**：严禁手改 `app/lib/l10n/gen/`、`app/assets/skills/`、`sdk/plugin-kit/types/`、`sdk/plugin-kit/lib/bridge/`、`sdk/plugin-kit/lib/messages.json`、`sdk/plugin-kit/test/parity/` 及 `app/tool/make_*.py` 产物。修改输入后运行对应生成器：
   - 界面文案：`app/lib/l10n/parts/`（`*_zh.arb` 与 `*_en.arb` 同步）→ `python3 app/tool/l10n_merge.py`（校验 `--check`）
   - 用户指南：`docs/guide/`（含 `docs/guide/harmony/`）→ `python3 app/tool/guide_sync.py`（校验 `--check`）
   - 回放查看器：`site/share/` → `python3 app/tool/make_replay_viewer.py`（校验 `--check`）
   - 插件 SDK（按序）：`node sdk/plugin-kit/scripts/gen-types.mjs` → `sync-bridge.mjs` → `sync-messages.mjs` → `gen-parity.mjs` → `gen-controls-parity.mjs` → `sync-skill.mjs`（`(cd sdk/plugin-kit && npm test)` 统一防过期）
4. **三端平台分支与运行时边界**：
   - `androidSystemFeaturesProvider`（`app/lib/state/android_features.dart`）在 iOS 与鸿蒙上均为 `false`；仅鸿蒙分支须判断 `operatingSystemProvider == 'ohos'`，iOS 共用安卓设置项用 `SettingSpot.iosToo`。
   - 鸿蒙改动**不得改变 Android 运行时字节与行为**（门禁 `tooling/ohos/run-gates.sh` 对照主线）；ArkTS 按严格模式写，改 `app/ohos/` 必跑 `tooling/ohos/check-arkts.sh`。
   - 共享 Dart 新增 `MethodChannel` 时须核对三端注册，iOS 侧同步更新 `tooling/ios/CHANNEL_COVERAGE.md` 并跑 `python3 -B tooling/ios/test-channel-contract.py`。
   - 引擎补丁走 `runtime/patches/series` + `runtime/patches/pins.json`（必登记 `targetSets`）；`runtime/patches/zzzzzz-session-deletion.diff` 文件名由 `runtime/lib/rtbuild.py` 硬编码检查、`runtime/bridge/dsh-go-bridge/cordis.patch.yml` 的 `# --- shared rows ---` 是构建切分标记，不可破坏。
5. **协议双端对齐与危险操作**：改客户端、Bridge 或插件协议须同时检查对端与旧版本兼容；删除会话、权限、凭据等危险操作以 Host/引擎实际返回为准，失败返回稳定错误码，不静默吞掉；新增 Bridge 路由须同步 `runtime/bridge/dsh-go-bridge/lib/index.js`（分派 + `CAPABILITIES`）、[`docs/design/bridge-contract.md`](design/bridge-contract.md) 与 `packages/dsh_client/`。
6. **真机验证边界与文档防腐烂**：
   - 手机操控、PRoot/直接启动、APK 自更新、iOS 后台持续运行/XCTest/iSH、鸿蒙 HMS/后台/语音/卡片均须真机验证，桌面测试与 CI 不可替代。
   - **补丁不再单建维护合同**：新增或修改 `runtime/patches/` 补丁只维护 `.diff` + `runtime/patches/pins.json` + 对应 `runtime/tests/` 回归测试（在测试顶部简注不变量）与 commit/PR 描述，不再为单个补丁新建维护文档。

### 4.2 CI 工作流分工（`.github/workflows/`）

| 分组 | 工作流 | 职责 |
|---|---|---|
| **通用 CI 与准入** | `ci.yml`、`pr-gate.yml`、`goldens.yml` | PR 按路径筛选 / `main` 全量验证（含文档卫生门禁，看 `CI OK`）、自动关闭外部 PR、手动渲染 golden |
| **Android 运行时与发布** | `runtime.yml`、`tawcroot-compat.yml`、`release-apk.yml`、`phone-delay-benchmark.yml` | rootfs 运行时构建、tawcroot 兼容检查、手动发版 APK、手机操控延迟基准 |
| **iOS 验证** | `ios-compile.yml`、`ios-guest.yml`、`ios-ui-tour.yml` | 模拟器/未签名 IPA 与嵌入式引擎回归、iSH guest 策略与构建、iOS UI 巡检 |
| **HarmonyOS 构建** | `ohos-compile.yml`、`ohos-hap.yml`、`ohos-release-dispatch.yml` | macOS 编译 Dart AOT 产物（监听 `main`/`ohos/**` 等）、公开未签名 HAP 组装、发版派发 |

> 完整本地验证命令见 [`CONTRIBUTING.md`](../CONTRIBUTING.md)。

## 5. 权威活文档索引

> 本节统一登记仓库长期维护的活文档。**`docs/design/` 根目录下的全部一级设计规范均在此登记**；鸿蒙专题规范统一登记在 [`docs/design/harmonyos/README.md`](design/harmonyos/README.md)。

### 5.1 工程、平台、运维与维护参考
- [`CONTRIBUTING.md`](../CONTRIBUTING.md) · [`docs/release.md`](release.md) · [`docs/changelog.md`](changelog.md) — 贡献与验证、发版流程、版本变更记录
- [`docs/i18n.md`](i18n.md)（[`i18n.en.md`](i18n.en.md)）— 界面文案与静态/增量国际化流程
- [`app/ios/README.md`](../app/ios/README.md) · [`tooling/ios/CHANNEL_COVERAGE.md`](../tooling/ios/CHANNEL_COVERAGE.md) · [`tooling/ios/phone-control/UI-CONTRACT.md`](../tooling/ios/phone-control/UI-CONTRACT.md) · [`tooling/ios/phone-self-runner/README.md`](../tooling/ios/phone-self-runner/README.md) — iOS 工程、通道覆盖与手机操控自运行器
- [`app/ohos/README.md`](../app/ohos/README.md) · [`runtime/ohos/README.md`](../runtime/ohos/README.md) · [`tooling/ohos/README.md`](../tooling/ohos/README.md) · [`tooling/ohos/GATES.zh.md`](../tooling/ohos/GATES.zh.md) — 鸿蒙工程、运行时与全量门禁
- [`docs/maintenance/provider-quirks.md`](maintenance/provider-quirks.md) · [`docs/maintenance/runtime-invariants.md`](maintenance/runtime-invariants.md) · [`docs/maintenance/dsh022-saved-preset-migration.md`](maintenance/dsh022-saved-preset-migration.md) — 上游模型兼容怪癖、跨层运行时不变量与历史预设迁移
- [`docs/testing/device-probes.md`](testing/device-probes.md) · [`docs/phone-eval/README.md`](phone-eval/README.md) — 真机探针说明与手机操控评测基准
- [`docs/forum/deploy.md`](forum/deploy.md) · [`docs/ops/workshop-deploy.md`](ops/workshop-deploy.md) · [`services/share-worker/README.md`](../services/share-worker/README.md) · [`services/share-worker/docs/workshop-api.md`](../services/share-worker/docs/workshop-api.md) — 论坛、工坊与 Worker 运维部署

### 5.2 对外用户与生态作者指南
- [`docs/guide/README.md`](guide/README.md) · [`docs/guide/harmony/README.md`](guide/harmony/README.md) — App 双语用户指南（常规版与鸿蒙版，内置教学技能真源）
- [`docs/plugins/README.md`](plugins/README.md) · [`sdk/plugin-kit/README.md`](../sdk/plugin-kit/README.md) · [`market/README.md`](../market/README.md) — 插件作者教程、SDK 手册与插件市场
- [`docs/pets/README.md`](pets/README.md) · [`docs/live2d/README.md`](live2d/README.md) — 宠物包与 Live2D 伙伴素材作者指南
- [`packages/dsh_client/README.md`](../packages/dsh_client/README.md) · [`packages/dsh_remote/README.md`](../packages/dsh_remote/README.md) · [`packages/dsh_tavern/README.md`](../packages/dsh_tavern/README.md) · [`runtime/media/dsh-media/README.md`](../runtime/media/dsh-media/README.md) — 核心包与捆绑插件入口

### 5.3 设计与协议规范登记表（`docs/design/` 全量登记）
- **桥接与原生插件**：
  - [`docs/design/bridge-contract.md`](design/bridge-contract.md) — Bridge `/dsh-go/v1/*` HTTP/WS 协议契约
  - [`docs/design/native-plugins-protocol.md`](design/native-plugins-protocol.md) — 原生插件协议 v1（清单/调用/流/媒体/文件）
  - [`docs/design/native-plugins-views.md`](design/native-plugins-views.md) — 声明式插件视图 DSL、组件与预算规格
  - [`docs/design/plugin-seams.md`](design/plugin-seams.md) — 原生插件座位规划、Web 岛屿与插件市场集成
  - [`docs/design/plugin-config.md`](design/plugin-config.md) — 插件配置 Schema 读写与安全字段编辑
- **手机操控与跨端**：
  - [`docs/design/phone-control.md`](design/phone-control.md) — 手机操控安全门、浮层、特权背景屏与技能录放
  - [`docs/design/phone-runtime.md`](design/phone-runtime.md) — 手机操控运行时契约（含 Kotlin 单测解析的可执行 JSON 示例）
  - [`docs/design/harmonyos/README.md`](design/harmonyos/README.md) — 鸿蒙宿主、运行时、平台通道与语音专题总索引
- **伙伴、社交、酒馆与桌宠**：
  - [`docs/design/companion.md`](design/companion.md) — 伙伴小屋、记忆、通知留意、常驻与适配契约
  - [`docs/design/companion-social.md`](design/companion-social.md) — 伙伴门廊社交、盲信箱与串门协议
  - [`docs/design/whale-island.md`](design/whale-island.md) — 鲸屿 3D 盒庭与认领机制
  - [`docs/design/roleplay.md`](design/roleplay.md) — 酒馆 Roleplay 兼容、代理与界面规格
  - [`docs/design/pets.md`](design/pets.md) — 桌宠精灵包格式、动作与悬浮交互
- **语音、媒体、外观与动效**：
  - [`docs/design/voice-speech.md`](design/voice-speech.md) — 语音输入、实时通话、TTS/ASR 与流式字幕
  - [`docs/design/media-generation.md`](design/media-generation.md) — 媒体生成模型目录、协议头与预算规格
  - [`docs/design/theme-packs.md`](design/theme-packs.md) — 主题包、字体与外观扩展规格
  - [`docs/design/libraries-fx.md`](design/libraries-fx.md) · [`docs/design/polish-guide.md`](design/polish-guide.md) — 着色器特效库与界面动效/打磨规范
- **分享、工坊、更新与统计**：
  - [`docs/design/sharing.md`](design/sharing.md) — 分享码脱敏导出与端到端加密托管链接
  - [`docs/design/workshop.md`](design/workshop.md) — 创意工坊客户端与 Worker 接口设计
  - [`docs/design/delta-update.md`](design/delta-update.md) — Android 增量更新包与自更新安装校验
  - [`docs/design/usage-metrics.md`](design/usage-metrics.md) — 匿名使用统计日账本与 Worker 上报报表
>>>>>>> upstream/main
