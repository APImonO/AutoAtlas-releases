# AutoAtlas Releases（分发仓库）

本仓库是 **AutoAtlas 的独立分发仓库**，只存放已构建并校验过的发布产物、校验和、下载索引与发布说明。
源码与开发文档在平行的源码仓库：`../AutoAtlas`（本仓库不是源码镜像）。

> **当前版本：v0.3.0-preview（Windows x64，2027-01-01 体验刷新；源码 `f05b15c`，281 tests，已 push/clean）**
> 本轮新增 **`atlas studio --open`**（起浏览器 Studio 后自动打开默认浏览器）、**完整双语 Studio UI**（`ui/i18n.js` 98 KB；中文 / English 语言选择器 + 3 步向导）、
> **Lite 安装**（`install.ps1 -Lite`，约 3.5 MB：只装 CLI + 浏览器 Studio，无需桌面壳/WebView2；默认仍是 Full）、
> **可选自动更新**（默认关闭；显式 `-AutoUpdate` / `scripts/update.ps1`）、**English edition 文档**与 `docs/GAP_LIST.md`。
> 沿袭 281-test 线的 **C Studio UI**（`/api/auto/*` + `#auto-section` 三步审批）、**Change Proof MVP**（`atlas proof` / `proof verify`；**self-integrity only，不是签名**）、
> 证据链 `atlas evidence`、Studio 审计画布 / run before-after / 人审记录、`auto-prompt` / `auto-rewrite`；两个 zip 均含最新 **5 文件 `ui/`**（index、style、app、demo-state、**i18n**）。
> **先前快照**：`636a704`（281 tests，10:43）、`995dc91`（267 tests）、`f364ecc`（226 tests）；均已被本包取代。
> 这是一个**预览 / 评估构建**：未代码签名、无 NSIS/MSI 安装器、无单实例；自动更新默认关闭（opt-in）；Windows SmartScreen 可能提示未知发布者。
> **许可证：Apache License, Version 2.0（Apache-2.0）**，见 [LICENSE](LICENSE)；两个 zip 内也各带 `LICENSE.txt`。
> 源码：<https://github.com/APImonO/AutoAtlas> · 本分发仓库：<https://github.com/APImonO/AutoAtlas-releases>
> **GitHub Release**：<https://github.com/APImonO/AutoAtlas-releases/releases/tag/v0.3.0-preview>（tag 与 GitHub Release 对齐；
> 本轮刷新后的附件由维护者上传，下载后请以本仓库 `SHA256SUMS.txt` 为准；若页面附件仍为旧包，以本仓库新哈希为准）
> **English release notes**：[releases/v0.3.0/RELEASE_NOTES.en.md](releases/v0.3.0/RELEASE_NOTES.en.md)

## 下载

| 产物 | 内容 | 大小 | SHA-256（前 8 … 后 8） |
|---|---|---:|---|
| [AutoAtlas-CLI-v0.3.0-windows-x64.zip](releases/v0.3.0/AutoAtlas-CLI-v0.3.0-windows-x64.zip) | `atlas.exe` + `ui/`（**5** 静态资源）+ `README.txt` + `LICENSE.txt` | **3,502,342 B** | `2a351490…00734f1d` |
| [AutoAtlas-Studio-v0.3.0-windows-x64.zip](releases/v0.3.0/AutoAtlas-Studio-v0.3.0-windows-x64.zip) | `autoatlas-desktop.exe` + `WebView2Loader.dll` + `ui/`（**5** 静态资源）+ `README.txt` + `LICENSE.txt` | **15,940,115 B** | `497e01a4…926c41c9` |

完整哈希在 [releases/v0.3.0/SHA256SUMS.txt](releases/v0.3.0/SHA256SUMS.txt)；机器可读信息在 [manifest.json](releases/v0.3.0/manifest.json) 与 [releases/latest.json](releases/latest.json)。
发布说明：[releases/v0.3.0/RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)（中文）· [RELEASE_NOTES.en.md](releases/v0.3.0/RELEASE_NOTES.en.md)（English，第 6 个附件）。

解包后二进制（`manifest.json` 亦有记录）：

- CLI `atlas.exe`：**10,532,002 B** · `a8db81737d3115948f736d5815783d6502d984649bb5a5f72442f9b3e0b50d93` · `--version` → `atlas 0.3.0` · `studio --help` 含 `--open`
- Studio `autoatlas-desktop.exe`：**37,159,920 B** · `dc4b2a50d8393ba209daa679cd3ee64f76ab700349e2269537a01b2a30b25a90`
- Studio 附带 `WebView2Loader.dll`：160,880 B · `86545b66cdb0603bc26b626fb9ad610cb6e71f28d468f5ea66df23b03dda96d5`（未变）
- 两个 zip 的 `ui/`（**5 文件**，与源码 `studio/` 逐字节一致；`manifest.json` 的每个 artifact 下有 `ui[]`）：
  - `ui/index.html` 60,091 B · `fd13f5f97e04f0c516e31a3e0cfac2277157b5a4a38c61ec5c9d50b346ad56ec`
  - `ui/style.css` 171,555 B · `ae0ec5c53240f567202df4509920137c71fa5269cc5fa19422c3b396bac21339`
  - `ui/app.js` 383,527 B · `86ff2ece782a7775c08821f189a402a064906740a02f5d05cb1b538771ee2a49`
  - `ui/demo-state.js` 39,544 B · `18f906032a1dd7f1ab4611a53e4b321458490ef676034715ef11460a39e59c17`
  - `ui/i18n.js`（**新**）98,382 B · `ec4c9ac3f97f2a9cae75551f48e21bee7a6a019c13787ea7606b4af9241935a7`

zip 条目（标准正斜杠）：CLI **8** 条 = `atlas.exe`、`LICENSE.txt`、`README.txt`、5 个 `ui/*`；Studio **9** 条 = `autoatlas-desktop.exe`、`WebView2Loader.dll`、`LICENSE.txt`、`README.txt`、5 个 `ui/*`。

**解压后的目录要求**：CLI = `atlas.exe` 与 `ui\` 同目录（如 `AutoAtlas-CLI\ui\`；一键安装为 `bin\ui\`）；Studio = `autoatlas-desktop.exe`、`WebView2Loader.dll` 与 `ui\` 同目录（如 `AutoAtlas-Studio\ui\`；一键安装为 `studio\ui\`）。
解压整个 zip 即可；**不要只拷贝单个 exe**。

## 校验（先校验再运行）

```powershell
# 在本仓库根目录
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-release.ps1 -Release v0.3.0
# 或者手工：
Get-FileHash .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -Algorithm SHA256
Get-Content .\releases\v0.3.0\SHA256SUMS.txt
```

`SHA256SUMS.txt` 是下载物的权威校验和；`manifest.json` 还记录了解包后二进制、`ui[]` 与 `WebView2Loader.dll` 的 SHA-256。
`SHA256SUMS.txt`、`manifest.json`、`RELEASE_NOTES.md`、`RELEASE_NOTES.en.md` 也会作为 GitHub Release 附件提供（与两个 zip 一起）。

## 安装 / 使用

### 推荐：Lite 轻量安装（只装 CLI + 浏览器 Studio）

源码仓库（main `f05b15c`）提供 **`scripts/install.ps1`**（不在 zip 里）。按源码 README 的建议，**先把脚本存成文件再运行**，不要把远端脚本直接管道给 `iex`：

```powershell
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/APImonO/AutoAtlas/main/scripts/install.ps1" -OutFile "$env:TEMP\install-autoatlas.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "$env:TEMP\install-autoatlas.ps1" -Lite
```

- **Lite**：只下载 CLI zip（约 **3.5 MB**），装 `bin\atlas.exe` + `bin\ui\`（+ LICENSE/README、`install.json`，`installMode="lite"`）；**无桌面壳、无需 WebView2**。装完开新终端：`atlas studio . --open` 即用浏览器 Studio。
- **Full（默认，不带 `-Lite`）**：CLI + Studio 桌面壳（两个 zip 约 19 MB；需 WebView2 Runtime）。安装到 `%LOCALAPPDATA%\AutoAtlas`，并把 `bin` 加入用户 PATH（`-NoPath` 跳过）。
- 参数：`-Lite`、`-Tag`、`-InstallDir`、`-NoPath`、`-FromDirectory`（离线，仍强制 SHA-256）、`-SkipCli` / `-SkipStudio`（`-Lite` 与 `-SkipCli` 互斥）、`-AutoUpdate`（见下）。
- 已装 Full 后重跑 `-Lite`：保留 CLI + `bin\ui\`，校验通过后移除 `studio\` 桌面组件，`install.json` 改为 `"lite"`。
- **自动更新默认关闭**：仅显式 `-AutoUpdate`（安装成功后）或 `scripts/update.ps1 -RegisterAutoUpdate` 才登记**当前用户**每日计划任务（默认 09:00，任务名 `AutoAtlas Auto Update`；`-TaskName`/`-TaskTime` 可改；仅登录时运行）。`scripts/update.ps1` 读安装元数据 + release feed → 只有更高版本才调用现有 `install.ps1`（沿用其 SHA256 校验/回滚/版本复核）；手动 `-CheckOnly`、`-UnregisterAutoUpdate`。
- 限制：自动更新不是后台服务/托盘，不是系统级安装，无签名更新根、无 delta；完整性依赖同源 SHA-256（不是签名）；登记失败只 warning、不回滚安装。详见源码 `docs/UPDATES.md`（[English](https://github.com/APImonO/AutoAtlas/blob/main/docs/en/UPDATES.md)）。
- 若 raw URL 暂不可用，请按下面手动解压。

### CLI（`atlas.exe`，手动 zip）

```powershell
Expand-Archive .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-CLI -Force
.\AutoAtlas-CLI\atlas.exe --version            # atlas 0.3.0

# 零配置一次看结果（在你要检查的仓库里）
.\AutoAtlas-CLI\atlas.exe audit .
.\AutoAtlas-CLI\atlas.exe audit . --json > audit.json
.\AutoAtlas-CLI\atlas.exe badge --from-json audit.json --out badge.svg

# 启动浏览器版 Studio（使用 exe 同目录 bundled ui\；--open 自动打开默认浏览器）
.\AutoAtlas-CLI\atlas.exe studio . --open
.\AutoAtlas-CLI\atlas.exe studio . --open --port 4320   # 换端口
.\AutoAtlas-CLI\atlas.exe studio . --port 4337          # 不带 --open：只打印 URL

# 证据链（只读投影；不跑 commands / 不改 verdict）
.\AutoAtlas-CLI\atlas.exe evidence . --json

# Change Proof（只读投影 + 自校验，不是签名）
.\AutoAtlas-CLI\atlas.exe proof .                 # 取最新 run；--run <ID> 指定；--json / --out <file>
.\AutoAtlas-CLI\atlas.exe proof verify <FILE>     # exit 0 合法 / 1 无效或篡改 / 2 不可读或用法错误

# 证据驱动草稿：默认只读预览；--write 只写草稿；--apply 需人工确认
.\AutoAtlas-CLI\atlas.exe auto-prompt .
.\AutoAtlas-CLI\atlas.exe auto-prompt . --write
.\AutoAtlas-CLI\atlas.exe auto-prompt . --apply <ID> --expect-hash <HASH> --yes
# 审批式本地改写（必须显式 --approve <ID>:<HASH>；需自带 agent CLI；CI 不要调用）
.\AutoAtlas-CLI\atlas.exe auto-rewrite . --approve <ID>:<HASH> --agent-cmd "<your-agent-command>"

# 其他主要入口（详见源码仓库 README / docs/USAGE.md / docs/en/USAGE.md）
.\AutoAtlas-CLI\atlas.exe gate . --quiet
.\AutoAtlas-CLI\atlas.exe prompt . --goal "..." --module <module>
.\AutoAtlas-CLI\atlas.exe fix-prompt . --print
.\AutoAtlas-CLI\atlas.exe rewrite . --agent-cmd "<your-agent-command>" --max-attempts 3
.\AutoAtlas-CLI\atlas.exe link . --check
```

- `audit` / `gate` 退出码：`0` 通过（含 advisory）、`1` BLOCKED 或 UNKNOWN、`2` 用法/执行错误；`badge` 是渲染器，成功生成即 `0`。
- `studio <PATH> [--open] [--port <PORT>]`：服务监听后用默认浏览器打开 Studio URL（**本轮新参数 `--open`**；失败时打印 URL）；不带 `--open` 只打印地址。
  `assets: <目录>` 行显示实际资源目录：优先 `AUTOATLAS_STUDIO_DIR`；否则项目根 `studio\` → exe 同目录 `ui\` / `studio\` → 父目录 `ui` / `studio\ui` → 源码/cwd `studio\`。本 zip 自带 `ui\`，**源码不在也能用**。
- `evidence` 是只读投影器：成功产出即 `0`（即使 verdict 是 BLOCKED/UNKNOWN）；坏/缺输入 exit 2；不会重新分析、不会改 verdict/artifacts。
- `proof` 是只读投影器（唯一写入是显式 `--out`）；`proof verify` 只查结构/内部一致性/proofHash：**self-integrity only，不是密码学签名、不是来源证明、不重新验证事实为真**。
- `auto-prompt` 默认只读；`--write` 只写 `.autoatlas/auto/prompts/` 草稿；`--apply <ID> --expect-hash <HASH> --yes` 才激活 active prompt。
- `auto-rewrite --approve <ID>:<HASH>` 必须同时匹配当前草稿 hash 与已 apply 的 active prompt hash，且证据未过期，否则 exit 2、不启动 agent；始终隔离、有上限、`--run-commands` 仅显式 opt-in。**`auto-rewrite` 是本地人工工具，CI 不应调用**。
- **C3 未实现**：`auto-prompt` / `auto-rewrite` / `proof` 不调用任何 LLM、网络模型或生成式 API。
- CLI 归档**不包含** demo 仓库；请对你自己的项目运行，或用 `git clone` 源码仓库获取 `examples/`。
- `rewrite` 是 agent-agnostic runner；**不内置 LLM**，真实 Claude Code / Codex 未在本发布实测（测试用 Node 假 agent）。`--run-commands` / `--sarif` 等 opt-in 选项需明确传入；默认静态评估。

### AutoAtlas Studio（桌面端，手动 zip；可选）

```powershell
Expand-Archive .\releases\v0.3.0\AutoAtlas-Studio-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-Studio -Force
.\AutoAtlas-Studio\autoatlas-desktop.exe D:\path\to\your\project
```

- **必须把项目根目录作为参数传入**（或设置 `AUTOATLAS_PROJECT_ROOT`）；不带参数会回退到编译机上的 `examples/polyglot-demo`。
- 保持 `WebView2Loader.dll`、`ui\`（**5 文件**：`index.html`、`style.css`、`app.js`、`demo-state.js`、`i18n.js`）与 `autoatlas-desktop.exe` 同目录；解压整个 zip 即可。
- 需要 **Microsoft Edge WebView2 Runtime**。**桌面壳可选**：Lite（仅 CLI zip）在浏览器里提供同一套 Studio UI。
- **本轮新增双语 UI**：标题栏语言选择器 `#lang-select`（中文 / English；`i18n.js`）；切换后菜单、证据链、C 面板、向导等变英文（CDP 实测 `setLang('en')` 后 `html lang=en-US`）。
- **C Studio UI 三步向导**：`#auto-section` 中 `1 Review draft → 2 Save & apply → 3 Approve & run`：只读预览 `POST /api/auto/draft {write:false}`；显式保存草稿只写 `.autoatlas/auto/prompts/`；
  显式 apply（expect-hash + yes）才复制到 active prompt；运行需显式勾选批准 + agent 命令与上限 → `POST /api/auto/rewrite`。默认不写盘、不跑 agent；无 LLM；坏批准 → 400 不建 run。
- 之前的 Studio 能力：模块审计徽标、只读证据链 Inspector、run 选择器与真实 before/after、模块级人工审阅（只记录不改 verdict）、文件编辑/保存冲突/备份恢复/查找替换等。
- 无 NSIS/MSI 安装器、无单实例、无代码签名；不会自动修改你的源码，除非你在改写对话框显式选择原位模式并确认（失败/违规会回滚）。

### Change Proof MVP 与 English edition

- `atlas proof . --out proof.json` / `atlas proof verify proof.json`：见上。**self-integrity only**。详见源码 `docs/CHANGE_PROOF.md` / `docs/en/CHANGE_PROOF.md`。
- 英文文档：`README.en.md`、`docs/en/{ARCHITECTURE,CHANGE_PROOF,GAP_LIST,INSTALL,RESULTS_SUMMARY,UPDATES,USAGE}.md`；本仓库含英文版 `RELEASE_NOTES.en.md`。
- 中文缺口清单：`docs/GAP_LIST.md`（源码仓库）——如实列出未完成/未证实项，不是承诺路线。

## 本次刷新历史（2027-01-01）

| | f364ecc（226 tests） | 995dc91 + ui hotfix（267 tests） | 636a704（281 tests） | **f05b15c（当前，281 tests）** |
|---|---|---|---|---|
| CLI zip | 2,854,614 B · `e9842419…ac200217` | 3,260,659 B · `fe169f95…6e518da0` | 3,461,188 B · `2290f668…6c7d590c` | **3,502,342 B · `2a351490…00734f1d`** |
| Studio zip | 13,404,780 B · `11c758f8…e4451cfd` | 14,592,764 B · `8b521b89…74d74fbf` | 15,303,114 B · `a9946839…74bf28b0` | **15,940,115 B · `497e01a4…926c41c9`** |
| `atlas.exe` | 8,851,011 B · `6cf0d81f…a6344799` | 9,824,606 B · `3b9d0c31…df59be32` | 10,531,090 B · `582cd042…68ce358a` | **10,532,002 B · `a8db8173…e0b50d93`** |
| `autoatlas-desktop.exe` | 33,730,191 B · `a59ddbab…4174ad9c` | 35,414,734 B · `f61663f6…b402d50d` | 36,563,661 B · `4a26d7a9…86324b5d` | **37,159,920 B · `dc4b2a50…30b25a90`** |
| zip 内 `ui/` 文件数 | 0 | 4（hotfix 补） | 4 | **5（+ `i18n.js`）** |
| 测试 | 226 passed | 267 passed / 0 failed | 281 passed / 0 failed | **281 passed / 0 failed**（27 result 行） |

- **本轮（f05b15c）新增**：`atlas studio --open`、完整双语 Studio UI（`i18n.js` + `#lang-select`）、C 面板 3 步向导、`-Lite` 轻安装（推荐）、可选自动更新（`-AutoUpdate` / `update.ps1`，默认关闭）、English edition 文档、`docs/GAP_LIST.md`；`ui/app.js` 383,527 B、`style.css` 171,555 B、`index.html` 60,091 B、`i18n.js` 98,382 B。
- **上一轮（636a704）新增**：C Studio UI（`/api/auto/*` + `#auto-section`）、Change Proof MVP（`atlas proof` / `proof verify`，`tests/proof.rs` 13）、`tests/studio_evidence.rs` 6；267→281。
- 更早：`995dc91` 新增 `atlas evidence`、B1–B4、`auto-prompt` / `auto-rewrite`；hotfix 轮把 `ui/` 打进 zip 并让 `find_studio_dir` 优先 exe 同目录 `ui\`。
- `tag` 统一为 `v0.3.0-preview`；分发目录仍 `releases/v0.3.0`，资产文件名不变。完整历史见 [CHANGELOG.md](CHANGELOG.md) 与 [RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md) / [RELEASE_NOTES.en.md](releases/v0.3.0/RELEASE_NOTES.en.md)。

## 仓库结构

```
AutoAtlas-releases/
├─ README.md                 本文件（下载/校验/使用）
├─ CHANGELOG.md              版本摘要
├─ LICENSE                   Apache-2.0
├─ .gitignore
├─ scripts/
│  └─ verify-release.ps1      按 SHA256SUMS.txt + manifest.json 校验
└─ releases/
   ├─ latest.json             机器可读最新版本指针（含 notesEn）
   └─ v0.3.0/
      ├─ AutoAtlas-CLI-v0.3.0-windows-x64.zip
      ├─ AutoAtlas-Studio-v0.3.0-windows-x64.zip
      ├─ SHA256SUMS.txt      zip 的权威 SHA-256
      ├─ manifest.json      版本/产物/解包后二进制哈希/ui[]/来源/限制
      ├─ RELEASE_NOTES.md   中文说明
      └─ RELEASE_NOTES.en.md  English edition（第 6 个附件）
```

> `ui/` 在**两个 zip 的根目录**里（不在 dist 目录单独存放）：`ui/index.html`、`ui/style.css`、`ui/app.js`、`ui/demo-state.js`、`ui/i18n.js`。
> 解压后即 `atlas.exe` 同目录（或安装后的 `bin\ui\`）与 `autoatlas-desktop.exe` 同目录（或安装后的 `studio\ui\`）。

## 来源与可复现性

- 构建快照：源码仓库 <https://github.com/APImonO/AutoAtlas>，commit `f05b15c0edeaf66b35ec081338da79b77c53e37f`（main，2027-01-01；已 push，工作树 clean；GitHub Release tag `v0.3.0-preview`）。
  `cargo test` 281 passed / 0 failed；Apache-2.0。以该 commit + 产物 SHA-256 标识。
- 本轮用**隔离 `CARGO_TARGET_DIR`** 构建（默认 `target\release\atlas.exe` 正被 4317/4318 服务占用，未杀服务、未覆盖被锁 exe）：
  `%TEMP%\atlas-r5-target-cli`（`cargo build --release`，exit 0，64.1s）与 `%TEMP%\atlas-r5-target-desktop`（`cargo build --release --manifest-path desktop/Cargo.toml`，exit 0，172.5s）；
  rustc/cargo 1.101.0 GNU；仅既有 ld manifest 告警。
- 解包后的 CLI / Studio zip 放在 `%TEMP%` 独立目录（demo 用副本、cwd 不在源码、`AUTOATLAS_STUDIO_DIR` 未设）实跑：`atlas studio` 与桌面壳的 `assets:` 均指向解包目录的 `ui`；
  `/`、`/app.js`、`/style.css`、`/demo-state.js`、`/i18n.js` 200 且 SHA 与包内一致；`POST /api/auto/draft {write:false}` 200 且 `written=false`；
  桌面 `#lang-select`（zh/en）、`window.AutoAtlasI18n`、`setLang('en')` → 英文界面、`#auto-section` 自动 preview；退出后端口释放。
- `scripts/verify-release.ps1 -Release v0.3.0` → ALL OK；离线 `scripts/test-install.ps1` → **218 checks passed**；`scripts/test-update.ps1` → **133 checks passed / 0 failed**（详见 RELEASE_NOTES / CHANGELOG）。
- 解包后 `atlas.exe --version` → `atlas 0.3.0`；`studio --help` 含 `--open`；`proof --help` / `proof verify --help` / `auto-prompt --help` / `auto-rewrite --help` / `evidence --help` exit 0。
- 本仓库**不含源码**；版本内容/已知限制以本仓库 `RELEASE_NOTES.md` / `RELEASE_NOTES.en.md` 与源码仓库文档为准。

## 发布流程（后续版本）

1. 在源码仓库更新版本号、构建并实跑验证（CLI `--version`/`--help`；桌面壳窗口 + `/api/health` + 退出）。
2. 新建 `releases/vX.Y.Z/`（preview 通道的 GitHub tag 为 `vX.Y.Z-preview`），放 zip 与各 `README.txt`；重算 `SHA256SUMS.txt` 与 `manifest.json`
   （记录 zip、解包后二进制 + `ui[]` 哈希、大小、构建命令、源码 commit）。
3. 更新 `releases/latest.json`、本 README 的版本/下载表、`CHANGELOG.md`、`RELEASE_NOTES.md` 与 `RELEASE_NOTES.en.md`。
4. 运行 `scripts/verify-release.ps1 -Release vX.Y.Z`；离线 `scripts/test-install.ps1 -FromDirectory <dist>\releases\vX.Y.Z` 与 `scripts/test-update.ps1 -ReleaseDir <dist>\releases\vX.Y.Z`；
   再 `git add` / `git commit` / `git tag vX.Y.Z`。
5. 如推到 GitHub：创建/更新 `vX.Y.Z-preview` Release 并把两个 zip 作为附件上传（附件必须与 `SHA256SUMS.txt` 一致）；
   `SHA256SUMS.txt`、`manifest.json`、`RELEASE_NOTES.md`、`RELEASE_NOTES.en.md` 也作为附件；LICENSE 与 zip 内 `LICENSE.txt` 一并保持更新。

## 已知限制（本轮 v0.3.0-preview 体验刷新）

- 仅 **Windows x64**；CLI 与桌面均为未签名的预览构建。无 NSIS/MSI 安装器、无单实例、无原生“打开文件夹/最近项目”对话框（桌面版用启动参数传项目根）；一键安装/更新是源码仓库的 PowerShell 脚本。
- 自动更新**默认关闭**、仅显式 `-AutoUpdate` / `update.ps1 -RegisterAutoUpdate` 才登记当前用户每日计划任务（默认 09:00、仅登录时运行）；无后台服务/托盘、无系统级安装、无签名更新根、无 delta；更新完整性为同源 SHA-256（不是签名）；登记失败只 warning、不回滚。
- 桌面壳默认项目根指向构建机路径，分发后**请显式传项目路径**；桌面壳**可选**（Lite 用浏览器 Studio）。
- **必须保留 bundled `ui\`（5 文件）与可执行文件同目录**（CLI：`atlas.exe` 旁；Studio：`autoatlas-desktop.exe` 旁）；解压整个 zip 即可，不要只拷贝 exe。`AUTOATLAS_STUDIO_DIR` 仍可覆盖资源目录。
- **`--open` 自动打开默认浏览器**：本轮仅核对 `--help` 与源码行为，为避免弹窗未实际触发；服务器/资源用不带 `--open` 验证通过。
- **Change Proof 是 self-integrity only**：不是密码学签名、不是来源/身份证明、不重新执行验证、不证明记录事实为真。
- **C3 未实现**（无外部 LLM 改写 prompt）；未内置 LLM；`rewrite` / `auto-rewrite` 需你自带 agent CLI；真实 Claude Code/Codex 未实测；无强 sandbox；无 git/PR 自动化；无 token/成本预算。
  `auto-rewrite` 是审批式本地人工工具，CI 不应调用；`auto-prompt` 默认只读，只有显式 `--write` / `--apply ... --yes` 才写；Studio 的 C UI 默认只读预览、显式批准才运行。
- 人审只记录不改 verdict；before/after 只保存摘要快照，不保存 patch 文本；旧 run 无快照时显示 not recorded。
- CI 工作流模板 / MCP 工具未在真实 GitHub 托管 runner / 真实 MCP 客户端实测；MCP 仍建议本地受信任客户端使用。
- 本轮 release 桌面实测覆盖页面加载、`#lang-select` / `setLang('en')` 双语切换、`#auto-section` 自动 preview、`POST /api/auto/draft` 只读 200 与退出；未逐键点完整「保存→apply→批准→fake agent」审批流（源码测试/E2E 记录支持）。
- 本轮未实跑在线 raw URL 安装（离线 `test-install.ps1` 218 checks 通过）；GitHub Release 附件需维护者上传后与本地哈希一致。
- 质量评估默认静态；`verification.strict` 是显式 opt-in；coverage/mutation 等未内建。
- 许可证：**Apache-2.0**（见 [LICENSE](LICENSE)）；再分发须遵守 Apache-2.0（保留版权与许可证声明、修改文件注明变更等）。第三方依赖保留各自许可证。
