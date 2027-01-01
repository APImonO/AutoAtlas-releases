# AutoAtlas v0.3.0-preview — Release Notes（2027-01-01 体验刷新：双语 Studio / `--open` / Lite 安装 / 可选自动更新）

- **发布日期**：2027-01-01（Asia/Shanghai；当日新一轮刷新。此前 636a704 的 281-test 包已被本包取代）
- **平台**：Windows x64
- **通道**：preview / 评估版（未代码签名）
- **来源**：源码仓库 <https://github.com/APImonO/AutoAtlas>，commit `f05b15c0edeaf66b35ec081338da79b77c53e37f`（main，2027-01-01；已 push，工作树 clean）
- **Release tag**：`v0.3.0-preview`（与 GitHub Release 对齐；分发目录仍为 `releases/v0.3.0`，资产文件名不变）
- **以前的快照**：`636a704`（281 tests，2027-01-01 10:43）、`995dc91`（267 tests）、`f364ecc`（226 tests）。**本次哈希以下表为准**。
- **English edition**：[RELEASE_NOTES.en.md](RELEASE_NOTES.en.md)（GitHub Release 第 6 个附件）。

## 本次刷新新增（相对 636a704 最终轮）

### 1) `atlas studio --open`（CLI 新参数，浏览器版 Studio 一键打开）

- `atlas studio <PATH> --open`：服务开始监听后，用**默认浏览器**打开 Studio URL（Windows 默认浏览器；若自动打开失败，打印 URL，手动打开即可）。
- 可配合 `--port`：`atlas studio . --open --port 4320`；不带 `--open` 时行为不变（只启动服务并打印 URL）。
- 本轮核对：`atlas studio --help` 输出包含 `--open`；**为避免弹窗未实际触发自动打开浏览器**，服务器与资源加载用不带 `--open` 的方式验证。

### 2) 完整双语 Studio UI + 3 步向导

- 新增 `ui/i18n.js`（**98,382 B**）；`index.html` / `style.css` / `app.js` 均更新：标题栏新增语言选择器 **`#lang-select`**（`中文` / `English`，`zh` / `en`）。
- 切换为 English 后整页 UI（菜单、证据链、C 面板、向导等）为英文；切换为中文为中文。CDP 实测：`window.AutoAtlasI18n` 存在；`setLang('en')` 后 `html lang=en-US`、菜单/面板文字变英文（`Structural Blueprint Workbench`、`Evidence-driven draft / Auto Rewrite` 等），再切回 `zh`。
- **证据驱动草稿 / Auto Rewrite 面板（`#auto-section`）加入 3 步向导**：
  `1 Review draft → 2 Save & apply → 3 Approve & run`（中文界面为对应中文步骤）；当前状态/只读提示/批准表单在同一面板。截图：`35-auto-guide.png`、`36-auto-guide-run.png`、英文界面 `37-english-evidence.png`、`38-english-auto.png`。
- **`ui/` 现为 5 个文件**：`index.html`、`style.css`、`app.js`、`demo-state.js`、`i18n.js`（两 zip 均含，逐字节等于源码 `studio/`）。

### 3) Lite 安装（推荐；`install.ps1 -Lite`）与默认完整安装

- **Lite**：只装 CLI zip（约 **3.5 MB** 下载；`atlas.exe` + `ui\` 网页资源 + 浏览器版 Studio），**无需桌面壳、无需 WebView2**；用 `atlas studio . --open` 打开浏览器 Studio。装后为 `bin\atlas.exe` + `bin\ui\`，`install.json.installMode="lite"`，没有 `studio\`。
- **Full（默认，不带 `-Lite`）**：CLI + Studio 桌面壳（CLI zip + Studio zip 共约 19 MB；需 WebView2 Runtime）。
- 已装 full 后重跑带 `-Lite` 的安装：保留 CLI + `bin\ui\`，校验通过后移除旧的 `studio\` 桌面组件，`install.json` 改为 `"lite"`。`-Lite` 与 `-SkipCli` 互斥。
- 源码仓库脚本（**不在 zip 里**）：`scripts/install.ps1 -Lite`、`-Tag`、`-InstallDir`、`-NoPath`、`-FromDirectory`（离线仍强制 SHA-256）、`-SkipCli` / `-SkipStudio`、`-AutoUpdate` 等。
- 安装脚本先下载 `SHA256SUMS.txt` 并校验 zip；校验失败**不解压、不动已有安装**。

### 4) 可选自动更新（默认关闭；`-AutoUpdate` / `scripts/update.ps1`）

- **默认 OFF**：安装器不登记任何计划任务；只有显式 `install.ps1 -AutoUpdate`（安装成功后）或手动运行 `scripts/update.ps1 -RegisterAutoUpdate` 才登记**当前用户**每日计划任务（默认 **09:00**，任务名 `AutoAtlas Auto Update`；`-TaskName` / `-TaskTime` 可改；仅登录时运行）。
- `scripts/update.ps1`：读 `install.json` + release feed → 数值版本比较（仅更高版本才更新、不降级）→ 以子进程调用**现有 `install.ps1`**（沿用其 SHA256 校验 / staging / 回滚 / 版本复核，不是第二套安装器）；成功写 `update-state.json`，真实失败写 `update.log` 且不写成功状态。手动：`-CheckOnly`、`-UnregisterAutoUpdate`。更新范围：完整 zip（Lite 只下 CLI zip，Full 下 CLI + Studio zip）。
- 实测：`scripts/test-install.ps1` **218 checks**（含 `-Lite`、`-AutoUpdate`、失败登记仅警告、任务清理、User PATH 不变）；`scripts/test-update.ps1` **133 checks**（含真实计划任务注册→查询→注销、坏 feed/篡改 zip 失败关闭、synthetic 9.9.9 升级、真实 LOCALAPPDATA 未动）。
- **限制**：不是常驻后台服务/托盘、不是管理员/系统级安装、无签名更新根、无 delta/增量补丁、无灰度/回退/多版本并存；`update.ps1` 仅 Windows x64 预览版；更新完整性是同源 SHA-256 校验，**不是签名**；登记失败只 warning（安装仍 exit 0、不回滚）。

### 5) English edition / 文档

- 英文文档：`README.en.md`、`docs/en/{ARCHITECTURE,CHANGE_PROOF,GAP_LIST,INSTALL,RESULTS_SUMMARY,UPDATES,USAGE}.md`。
- 中文：`docs/UPDATES.md`（自动更新）、`docs/INSTALL.md`（Lite/Full、升级卸载、故障排查）、`docs/USAGE.md`、`docs/GAP_LIST.md`（空缺清单）、`docs/RESULTS_SUMMARY.md`。
- 本发布新增英文版说明 **`RELEASE_NOTES.en.md`**（本目录；lead 作为第 6 个附件上传）。

## 下载与哈希（本次刷新）

| 文件 | 字节 | SHA-256 |
|---|---:|---|
| `AutoAtlas-CLI-v0.3.0-windows-x64.zip` | **3,502,342** | `2a351490215becf31d2d949e32f162daae30ef31af712c18eea96fa600734f1d` |
| `AutoAtlas-Studio-v0.3.0-windows-x64.zip` | **15,940,115** | `497e01a402e22292d0422f17a86047f6f1d11d82df13d5f36d04fdab926c41c9` |

解包后二进制（也记录在 `manifest.json`）：

- CLI `atlas.exe`：**10,532,002 bytes** · SHA-256 `a8db81737d3115948f736d5815783d6502d984649bb5a5f72442f9b3e0b50d93` · `--version` → `atlas 0.3.0` · `studio --help` 含 `--open`
- Studio `autoatlas-desktop.exe`：**37,159,920 bytes** · SHA-256 `dc4b2a50d8393ba209daa679cd3ee64f76ab700349e2269537a01b2a30b25a90`
- Studio 附带 `WebView2Loader.dll`：160,880 bytes · SHA-256 `86545b66cdb0603bc26b626fb9ad610cb6e71f28d468f5ea66df23b03dda96d5`（未变）

两个 zip 的 `ui/`（**5 文件**，与源码 `studio/` 逐字节一致；`manifest.json` 每个 artifact 下有 `ui[]`）：

| 文件 | bytes | SHA-256 |
|---|---:|---|
| `ui/index.html` | 60,091 | `fd13f5f97e04f0c516e31a3e0cfac2277157b5a4a38c61ec5c9d50b346ad56ec` |
| `ui/style.css` | 171,555 | `ae0ec5c53240f567202df4509920137c71fa5269cc5fa19422c3b396bac21339` |
| `ui/app.js` | 383,527 | `86ff2ece782a7775c08821f189a402a064906740a02f5d05cb1b538771ee2a49` |
| `ui/demo-state.js` | 39,544 | `18f906032a1dd7f1ab4611a53e4b321458490ef676034715ef11460a39e59c17` |
| `ui/i18n.js`（新） | 98,382 | `ec4c9ac3f97f2a9cae75551f48e21bee7a6a019c13787ea7606b4af9241935a7` |

zip 条目（标准正斜杠）：CLI 共 **8** 条 = `atlas.exe`、`LICENSE.txt`、`README.txt`、5 个 `ui/*`；Studio 共 **9** 条 = `autoatlas-desktop.exe`、`WebView2Loader.dll`、`LICENSE.txt`、`README.txt`、5 个 `ui/*`。

校验：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-release.ps1 -Release v0.3.0
# 或手工：
Get-FileHash .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -Algorithm SHA256
Get-Content .\releases\v0.3.0\SHA256SUMS.txt
```

`SHA256SUMS.txt` 覆盖两个 zip；`manifest.json` 另记录解包后二进制、`ui[]` 的 SHA-256。

## 捆绑的 Studio UI（bundled `ui/`，5 文件）

- 两个 zip 根均含 `ui/`（仅 5 个静态文件，不含 README/screenshots）。解压后：CLI 为 `atlas.exe` 同目录 `ui\`（一键安装后 `bin\ui\`）；
  Studio 为 `autoatlas-desktop.exe` 同目录 `ui\`（一键安装后 `studio\ui\`）。**不要只拷贝 exe**；解压整个 zip 即可。
- 资源目录解析（`src/studio.rs::find_studio_dir`）：`AUTOATLAS_STUDIO_DIR` 最高优先；否则项目根 `studio\` → exe 同目录 `ui\` / `studio\` →
  父目录 `ui` / `studio\ui` → 源码 `CARGO_MANIFEST_DIR/studio` → cwd `studio\`。**zip-only 安装会优先用解压目录的 `ui\`**，无需源码。
- 启动 `atlas studio <project>` 时 stdout 的 `assets: <目录>` 行会显示实际选用的资源目录，可据此确认。

## 安装

**推荐：轻量安装（Lite）** —— 源码仓库 `scripts/install.ps1`（在 main `f05b15c` 中；**不在 zip 里**）。按源码 README 建议，先存成文件再运行（不要把远端脚本直接管道给 `iex`）：

```powershell
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/APImonO/AutoAtlas/main/scripts/install.ps1" -OutFile "$env:TEMP\install-autoatlas.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "$env:TEMP\install-autoatlas.ps1" -Lite
```

装完开新终端（User PATH 生效）：`atlas --version` → `atlas 0.3.0`；`atlas audit .`；`atlas studio . --open`。
`-NoPath` 可跳过 PATH 修改；`-InstallDir <dir>` 自定义目录；`-FromDirectory .\releases\v0.3.0` 离线安装。
**Full 安装**：同一条命令不带 `-Lite`（默认即 Full：CLI + Studio 桌面壳）。
**开启可选自动更新**：在安装命令末尾加 `-AutoUpdate`（例如 `-Lite -AutoUpdate`）；默认关闭。详见源码 `docs/UPDATES.md` / `docs/en/UPDATES.md`。

**手动使用 zip：**

```powershell
Expand-Archive .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-CLI -Force
.\AutoAtlas-CLI\atlas.exe --version            # atlas 0.3.0
.\AutoAtlas-CLI\atlas.exe audit .
.\AutoAtlas-CLI\atlas.exe studio . --open      # 浏览器 Studio（默认浏览器；需同目录 ui\）

Expand-Archive .\releases\v0.3.0\AutoAtlas-Studio-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-Studio -Force
.\AutoAtlas-Studio\autoatlas-desktop.exe D:\path\to\your\project   # 桌面端；必须传项目路径（或设 AUTOATLAS_PROJECT_ROOT）
```

## CLI 包内容（zip 根，8 条）

- `atlas.exe`：AutoAtlas CLI v0.3.0（本快照 281 tests；含 `--open`）
- `ui\index.html`、`ui\style.css`、`ui\app.js`、`ui\demo-state.js`、`ui\i18n.js`：浏览器版 Studio 的静态资源（bundled，最新；双语）
- `README.txt`：使用说明（281 tests、Lite/`--open`/双语/自动更新、`proof` / `evidence` / `auto-*` 与限制）
- `LICENSE.txt`：Apache License 2.0 完整条款

本包**不包含 demo 仓库 / 源码**。快速验证（解包后实跑，exit 0）：

```powershell
.\atlas.exe --version                       # atlas 0.3.0
.\atlas.exe studio --help                   # 含 --open
.\atlas.exe proof --help                    # exit 0；Change Proof MVP
.\atlas.exe proof verify --help             # exit 0；self-integrity only
.\atlas.exe auto-prompt --help              # exit 0
.\atlas.exe auto-rewrite --help             # exit 0，含 --approve 说明
.\atlas.exe evidence --help                 # exit 0
.\atlas.exe auto-prompt .                   # 只读预览：只打印草稿，不写任何文件
.\atlas.exe studio . --port 4337            # assets: <exe dir>\ui
```

主要命令：`audit`、`badge`、`analyze`、`assess`、`gate`、`evidence`、`proof`、`auto-prompt`、`auto-rewrite`、`prompt`、`fix-prompt`、
`rewrite`、`link`、`studio`（`--open` / `--port`）、`mcp`、`baseline`。`audit` / `gate`：`0` 通过（含 advisory）、`1` BLOCKED 或 UNKNOWN、`2` 用法/执行错误；
`proof verify`：`0` 合法、`1` 无效/篡改、`2` 不可读/用法错误。

## Studio 包内容（zip 根，9 条）

- `autoatlas-desktop.exe`（Tauri 2 桌面壳，内嵌 Studio server；无边框窗口）
- `WebView2Loader.dll`（**必须与 exe 同目录**）
- `ui\index.html`、`ui\style.css`、`ui\app.js`、`ui\demo-state.js`、`ui\i18n.js`（**必须与 exe 同目录的 `ui\` 文件夹**；5 文件）
- `README.txt`
- `LICENSE.txt`（Apache-2.0 完整条款）

前置：Windows 10/11 x64 + Microsoft Edge WebView2 Runtime（Windows 11 通常自带）。启动时**必须传项目路径**；无参时回退到编译机上的
`examples/polyglot-demo` 路径，分发机器上通常不存在。**桌面壳是可选组件**：Lite（仅 CLI zip）通过浏览器即可用同一套 Studio UI。

本版 Studio 能力：文件打开/编辑/保存（baseHash 409 冲突对话框、每文件 20 份备份、历史版本/恢复、查找替换）、结构画布与策略/计划哈希归档、
Prompt 任务、执行改写对话框与结果面板、**审计徽标与只读证据链 Inspector、run 选择器与真实 before/after 对比、模块级人工审阅（只记录）、
证据驱动草稿 / Auto Rewrite 面板（3 步向导：只读预览 → 显式保存 → 显式 apply → 显式批准运行）、中文/English 双语切换**；
菜单/可调边栏/浮窗拖动、Tauri 桌面窗口控制。

## 本版其余内容（累积，沿自 636a704 的 281-test 线）

- **C Studio UI（`/api/auto/draft|apply|rewrite`）**：`#auto-section` 只读预览 `POST /api/auto/draft {write:false}` → 显式保存草稿（只写 `.autoatlas/auto/prompts/`）→
  显式 apply（expect-hash + yes）→ 显式批准 + agent 命令/上限 → `POST /api/auto/rewrite`；默认不写盘、不跑 agent、无 LLM；坏批准 → 400 且不创建 run。
- **Change Proof MVP**：`atlas proof [PATH] [--run <ID>] [--json] [--out <FILE>]` 只读投影已记录 rewrite run 为确定性 `autoatlas.change_proof` v1；
  `atlas proof verify <FILE> [--json]` 离线检查结构/内部一致性/proofHash（exit 0 合法、1 无效/篡改、2 不可读/用法错误）。
  **self-integrity only：不是密码学签名、不是来源/身份证明、不重新验证记录事实为真**。
- **证据链 / 人审 / 草稿**：`atlas evidence`（只读投影；demo 25 nodes / 10 evidence / 1 gap / 5 unknowns）、B1/B2 审计画布、B3 before/after、B4 人审记录、
  C1/C2 `auto-prompt`、C4 `auto-rewrite`。
- **入口 / 质量 / 接入**：`atlas audit`、`badge`；7 语言 adapter；`verification.strict`；`--run-commands`、`--sarif`；structure policy；
  `atlas rewrite`（隔离/in-place 快照回滚/Trust Guard）；MCP stdio（10 工具）；`atlas link`；CI 模板。
- **安装 / 更新脚本**：`scripts/install.ps1`、`scripts/update.ps1`、`test-install.ps1`、`test-update.ps1`（源码仓库 main；不在 zip 内）。

## 测试 / 验证快照（2027-01-01 本轮，本机实跑）

- **隔离 target 构建**（默认 `target\release\atlas.exe` 正被 4317/4318 服务占用，**未杀服务、未覆盖被锁 exe**）：
  `CARGO_TARGET_DIR=%TEMP%\atlas-r5-target-cli` → `cargo build --release` **exit 0，64.1s** → `atlas.exe` **10,532,002 B**（11:40:52 +08:00）；
  `CARGO_TARGET_DIR=%TEMP%\atlas-r5-target-desktop` → `cargo build --release --manifest-path desktop/Cargo.toml` **exit 0，172.5s** → `autoatlas-desktop.exe` **37,159,920 B**（11:42:41 +08:00）；
  仅既有 GNU ld `.rsrc merge failure: multiple non-default manifests` 告警（不阻断）。构建后 4317/4318 仍为原 PID 41092/43908，默认 exe mtime 仍 10:42:08。
- `cargo test`（clean `f05b15c`）：**281 passed / 0 failed**（27 个 result 行，16.8s，exit 0）。
- **独立解包实测**（`%TEMP%\autoatlas-r5-verify\{cli,studio}`；demo 副本；cwd 在 TEMP；未设 `AUTOATLAS_STUDIO_DIR`）：
  - CLI：`assets: …\cli\ui`；`/` 200（60,091 B = index.html）；`/index.html`、`/app.js`（383,527 B）、`/style.css`（171,555 B）、`/demo-state.js`（39,544 B）、
    **`/i18n.js` 200（98,382 B）** 均与解包 `ui/` SHA 一致；`/api/health` 200；`POST /api/auto/draft {"write":false}` → **200**（`written=false`、id `auto-ccb3ebcbc6da`、hash 64），
    demo 未生成 `.autoatlas/auto`；`--version` → `atlas 0.3.0`；`studio --help` 含 `--open`；`proof --help` 正常。
  - Desktop：启动于 **4319**（4317/4318 被既有服务占用，未触碰）；stdout **`assets: …\studio\ui`**、`[desktop] window ready: label="main" title="AutoAtlas Studio" 1600x1000`；
    `MainWindowTitle=AutoAtlas Studio`、Responding；CDP：`readyState=complete`、title `polyglot-demo · AutoAtlas Studio — 结构蓝图工作台`、`__TAURI__`、`is-desktop`、label `main`、1600×1000 @1.5 DPR；
    **`#lang-select` 存在且 options=[zh,en]、当前 zh、`html lang=zh-CN`、`window.AutoAtlasI18n` 存在**；scripts 顺序 `i18n.js → demo-state.js → app.js`；`#auto-section` `data-auto-state=preview`；
    `fetch('/i18n.js')` 200 `text/javascript`、`/app.js` 200、`/api/health` 200；**`AutoAtlasI18n.setLang('en')` 后 `html lang=en-US`、`#lang-select=en`、界面变英文**，C 面板显示三步向导
    `Evidence-driven draft / Auto Rewrite · 1 Review draft → 2 Save & apply → 3 Approve & run`；再切回 zh 并经 Tauri `close()` 退出，进程结束、4319/9230 释放（4317/4318 原服务仍在）。
- **`verify-release.ps1 -Release v0.3.0`**：`OK AutoAtlas-CLI-v0.3.0-windows-x64.zip (3502342 bytes)`、`OK AutoAtlas-Studio-v0.3.0-windows-x64.zip (15940115 bytes)`、`ALL OK: 2 download(s) match SHA256SUMS.txt (+ manifest)`，exit 0。
- **`scripts/test-install.ps1 -FromDirectory <dist>\releases\v0.3.0`**（新 zip）：**`ALL PASS: 218 checks passed`**（exit 0，34.6s；含 `-Lite` / `-AutoUpdate` / 5 文件 `ui\` / 回滚 / 任务清理 / User PATH 不变）。
- **`scripts/test-update.ps1 -ReleaseDir <dist>\releases\v0.3.0`**（新 zip）：**`total=133 passed=133 failed=0`**（exit 0，24.7s；`Task Scheduler exercised: yes (unique name, removed)`；真实 `%LOCALAPPDATA%\AutoAtlas` 未被创建/修改；User PATH 不变）。

## 已知限制（请先读）

- **预览构建，未代码签名**：SmartScreen 可能拦截。**无 NSIS/MSI 安装器、无单实例**；自动更新**默认关闭**、仅显式 `-AutoUpdate` / `update.ps1 -RegisterAutoUpdate` 时登记当前用户每日计划任务（默认 09:00、仅登录时运行）；**无后台服务/托盘、无系统级安装、无签名更新根、无 delta**；更新器只做同源 SHA-256 校验（不是签名）；登记失败只 warning、不回滚安装。
- 桌面壳默认项目路径指向构建机；分发后**必须传项目路径**或设置 `AUTOATLAS_PROJECT_ROOT`。**桌面壳是可选的**（Lite 用浏览器 Studio）。
- **解压/安装后必须保留 `ui\`（5 文件）与可执行文件同目录**（CLI：`atlas.exe` 旁；Studio：`autoatlas-desktop.exe` 旁）；不要只拷贝单个 exe。`AUTOATLAS_STUDIO_DIR` 仍可覆盖资源目录。
- **`--open` 自动打开默认浏览器**：本轮只核对 `--help` 与源码行为；为避免弹窗**未实际触发自动拉浏览器**。服务器与资源用不带 `--open` 验证通过。
- **Change Proof 是 self-integrity only**：`atlas proof verify` 不是密码学签名、不是来源/身份证明、不重新执行验证、也不证明记录的事实为真。
- **C3 未实现**：没有外部 LLM 改写/润色 prompt；`auto-prompt` / `auto-rewrite` / `proof` 不调用模型或网络。`auto-rewrite` 需你自带本地 agent CLI；
  **真实 Claude Code / Codex 未在本发布实测**（测试用 Node 假 agent）。**CI 不应调用 auto-rewrite**。无强 sandbox；无 git/PR 自动化；无 token/成本预算；`--in-place` 仅快照恢复（强杀/断电无法回滚）。
- 人审（B4）只记录、不改变 verdict/findings；B3 快照仅摘要、不保存 patch 文本；旧 run 无 before/after 时显示 not recorded。
- 默认静态评估（`verification.strict: false`）；`strict: true` 时 required 命令未测 → UNKNOWN；coverage/mutation/完整语义未内建。
- **CI / AI-PR Guardian workflow 未在 GitHub 托管 runner 实测**；MCP 只在本地做原始 stdio 测试，未在真实 MCP 客户端实测。
- 本轮实测范围：隔离 target 构建、281 tests、`--help`/`--version`、解包 CLI 起服 + 5 个 `ui` 资源 200 + `/api/auto/draft` 只读 200、解包桌面壳页面加载 / `#lang-select` / `setLang('en')` 切英文 / `#auto-section` preview / 退出；未逐键点完整「保存→apply→批准→fake agent」审批流（源码 E2E/stub 记录支持）。
  本轮未实跑在线 raw URL 安装（`test-install.ps1` 218 checks 离线通过）；GitHub Release 附件由维护者在本地产物生成后上传，下载后请以 `SHA256SUMS.txt` 校验。
- **许可证：Apache License 2.0**；完整条款见仓库根 `LICENSE` 与各 zip 内 `LICENSE.txt`。第三方依赖保留各自许可证。
- 构建源码：`f05b15c0edeaf66b35ec081338da79b77c53e37f`（已 push、clean；仅有一个未跟踪的 `advice.md` 未纳入构建）。
- 发布：<https://github.com/APImonO/AutoAtlas-releases/releases>（tag `v0.3.0-preview`）· 源码：<https://github.com/APImonO/AutoAtlas>。
