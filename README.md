# AutoAtlas Releases（分发仓库）

本仓库是 **AutoAtlas 的独立分发仓库**，只存放已构建并校验过的发布产物、校验和、下载索引与发布说明。
源码与开发文档在平行的源码仓库：`../AutoAtlas`（本仓库不是源码镜像）。

> **当前版本：v0.3.0-preview（Windows x64，构建快照 2027-01-01 刷新 + release-hotfix；源码 `995dc91` + 未提交的 `studio.rs` hotfix，267 tests）**
> 本次刷新用当前 main 重建了 CLI 与 Studio 桌面包：新增证据链（`atlas evidence`）、Studio 审计画布 / run before-after / 人审记录、
> 证据驱动草稿 `auto-prompt` 与审批式 `auto-rewrite`。上一快照为 2026-12-31 的 `f364ecc`（226 tests）。
> **release-hotfix（01:49）**：两个 zip 均新增根目录 `ui/`（`index.html`、`style.css`、`app.js`、`demo-state.js`，与源码 `studio/` 逐字节一致）；
> 解压/安装后分别位于 `atlas.exe` 同目录（`bin\ui\`）与 `autoatlas-desktop.exe` 同目录（`studio\ui\`）。`atlas studio` 与桌面壳无需源码即可加载 Studio 页面
> （优先解析 exe 同目录 `ui\`）。此前 01:42 第一轮刷新包缺这 4 个资源，已被本包取代；详见 [RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)。
> 这是一个**预览 / 评估构建**：未代码签名、无安装器（NSIS/MSI）、无自动更新、无单实例；Windows SmartScreen 可能提示未知发布者。
> **许可证：Apache License, Version 2.0（Apache-2.0）**，见 [LICENSE](LICENSE)；两个 zip 内也各带 `LICENSE.txt`。
> 源码：<https://github.com/APImonO/AutoAtlas> · 本分发仓库：<https://github.com/APImonO/AutoAtlas-releases>
> **GitHub Release**：<https://github.com/APImonO/AutoAtlas-releases/releases/tag/v0.3.0-preview>（tag 与 GitHub Release 对齐；
> 附件已刷新为当前 hotfix 包：两个 zip 均含 bundled `ui/`，并附 `SHA256SUMS.txt` / `manifest.json` / `RELEASE_NOTES.md`。下载后请以 `SHA256SUMS.txt` 与 manifest 为准）

## 下载

| 产物 | 内容 | 大小 | SHA-256（前 8 … 后 8） |
|---|---|---:|---|
| [AutoAtlas-CLI-v0.3.0-windows-x64.zip](releases/v0.3.0/AutoAtlas-CLI-v0.3.0-windows-x64.zip) | `atlas.exe` + `ui/`（4 静态资源）+ `README.txt` + `LICENSE.txt` | **3,260,659 B** | `fe169f95…6e518da0` |
| [AutoAtlas-Studio-v0.3.0-windows-x64.zip](releases/v0.3.0/AutoAtlas-Studio-v0.3.0-windows-x64.zip) | `autoatlas-desktop.exe` + `WebView2Loader.dll` + `ui/`（4 静态资源）+ `README.txt` + `LICENSE.txt` | **14,592,764 B** | `8b521b89…74d74fbf` |

完整哈希在 [releases/v0.3.0/SHA256SUMS.txt](releases/v0.3.0/SHA256SUMS.txt)；机器可读信息在 [manifest.json](releases/v0.3.0/manifest.json) 与 [releases/latest.json](releases/latest.json)。
发布说明：[releases/v0.3.0/RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)。

解包后二进制（`manifest.json` 亦有记录）：

- CLI `atlas.exe`：9,824,606 B · `3b9d0c31e454457398eef5e1e89559af095d3b952640f193a4ff7f05df59be32` · `--version` → `atlas 0.3.0`
- Studio `autoatlas-desktop.exe`：35,414,734 B · `f61663f6ab521a9eefeffafe9ac4a0d43b2658efb04ba49b5f18e2aeb402d50d`
- Studio 附带 `WebView2Loader.dll`：160,880 B · `86545b66cdb0603bc26b626fb9ad610cb6e71f28d468f5ea66df23b03dda96d5`（未变）
- 两个 zip 的 `ui/`（**bundled Studio 静态资源**，与源码 `studio/` 逐字节一致）：
  `ui/index.html` 59,434 B · `7fd4a060324ab44e67a3e790ba772abc310c2e3d58e81aae4d9df90795696402`；
  `ui/style.css` 144,289 B · `b2d306ad641bf4377769e315415699d0605b8aa2b7b12a7633cd42ff6e77fd73`；
  `ui/app.js` 336,155 B · `2a2aff710da7cbbf4bcda9c9392a5446e05cb97361c84cae187fbe0a906cdd54`；
  `ui/demo-state.js` 39,544 B · `18f906032a1dd7f1ab4611a53e4b321458490ef676034715ef11460a39e59c17`
  （`manifest.json` 的每个 artifact 下也有 `ui[]`）。

**解压后的目录要求**：CLI = `atlas.exe` 与 `ui\` 同目录（如 `AutoAtlas-CLI\ui\`；一键安装为 `bin\ui\`）；Studio = `autoatlas-desktop.exe`、`WebView2Loader.dll` 与 `ui\` 同目录（如 `AutoAtlas-Studio\ui\`；一键安装为 `studio\ui\`）。
解压整个 zip 即可；**不要只拷贝单个 exe**。

> 下载链接是仓库内相对路径；把本仓库推到 GitHub 后，也可以直接用 GitHub Releases 附件（见「发布流程」）。

## 校验（先校验再运行）

```powershell
# 在本仓库根目录
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-release.ps1 -Release v0.3.0
# 或者手工：
Get-FileHash .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -Algorithm SHA256
Get-Content .\releases\v0.3.0\SHA256SUMS.txt
```

`SHA256SUMS.txt` 是下载物的权威校验和；`manifest.json` 还记录了解包后二进制与 `WebView2Loader.dll` 的 SHA-256。
`SHA256SUMS.txt`、`manifest.json`、`RELEASE_NOTES.md` 也会作为 GitHub Release 附件提供（与两个 zip 一起）。

## 安装 / 使用

### 一键安装脚本（推荐）

源码仓库提供 **`scripts/install.ps1`**（推荐：先下载到临时文件，再运行；不要直接把网络内容管道给 `iex`）：

```powershell
$script = Join-Path $env:TEMP 'install-autoatlas.ps1'
Invoke-WebRequest https://raw.githubusercontent.com/APImonO/AutoAtlas/main/scripts/install.ps1 -OutFile $script
powershell -NoProfile -ExecutionPolicy Bypass -File $script
```

- 默认下载 GitHub Release `v0.3.0-preview` 的两个 zip + `SHA256SUMS.txt`，**先 SHA-256 校验，全部通过才解压**；校验失败不改已有安装。
- 安装到 `%LOCALAPPDATA%\AutoAtlas`：`bin\atlas.exe` + `bin\ui\`；`studio\autoatlas-desktop.exe` + `WebView2Loader.dll` + `studio\ui\`；`install.json` 记录真实 tag/哈希/文件清单。
- 默认只把 `bin\` 追加到 **User PATH**（不写 Machine PATH；已有不重复；重开终端生效）；`-NoPath` 完全不改 PATH。
- 支持 `-InstallDir <dir>`、`-SkipCli` / `-SkipStudio`、`-Tag <tag>`；离线可加 `-FromDirectory .\releases\v0.3.0`（仍强制 SHA-256）。
- 幂等重装；staging 换入，`atlas.exe --version` 验证失败会回滚已有安装。卸载：删安装目录并从用户 PATH 移除 `bin\`。
- 已实测（Windows PowerShell 5.1）：离线 `-NoPath` 90 checks ALL PASS；在线安装成功（约 11s）且校验通过；安装后的 `bin\atlas.exe studio` 与 `studio\autoatlas-desktop.exe` 均加载自带 `ui\`。
- 这是未签名 preview：无 MSI/NSIS、无自动更新、无单实例；SmartScreen 可能提示未知发布者。详见源码仓库 [docs/INSTALL.md](https://github.com/APImonO/AutoAtlas/blob/main/docs/INSTALL.md)。
- 若想手动控制，按下面手动解压；两种方式安装的二进制与本页校验和一致。

### CLI（`atlas.exe`，手动 zip）

```powershell
Expand-Archive .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-CLI -Force
.\AutoAtlas-CLI\atlas.exe --version            # atlas 0.3.0

# 零配置一次看结果（在你要检查的仓库里）
.\AutoAtlas-CLI\atlas.exe audit .
.\AutoAtlas-CLI\atlas.exe audit . --json > audit.json

# 生成可分享徽章
.\AutoAtlas-CLI\atlas.exe badge --from-json audit.json --out badge.svg

# 证据链（只读投影；不跑 commands / 不改 verdict）
.\AutoAtlas-CLI\atlas.exe evidence . --json
.\AutoAtlas-CLI\atlas.exe evidence . --out evidence.json

# 启动浏览器版 Studio（使用 exe 同目录 bundled ui\；默认端口 4317）
.\AutoAtlas-CLI\atlas.exe studio . --port 4337

# 证据驱动草稿：默认只读预览；--write 只写草稿；--apply 需人工确认
.\AutoAtlas-CLI\atlas.exe auto-prompt .
.\AutoAtlas-CLI\atlas.exe auto-prompt . --write
.\AutoAtlas-CLI\atlas.exe auto-prompt . --apply <ID> --expect-hash <HASH> --yes
# 审批式本地改写（必须显式 --approve <ID>:<HASH>；需自带 agent CLI；CI 不要调用）
.\AutoAtlas-CLI\atlas.exe auto-rewrite . --approve <ID>:<HASH> --agent-cmd "<your-agent-command>"

# 其他主要入口（详见源码仓库 README）
.\AutoAtlas-CLI\atlas.exe gate . --quiet
.\AutoAtlas-CLI\atlas.exe prompt . --goal "..." --module <module>
.\AutoAtlas-CLI\atlas.exe fix-prompt . --print
.\AutoAtlas-CLI\atlas.exe rewrite . --agent-cmd "<your-agent-command>" --max-attempts 3
.\AutoAtlas-CLI\atlas.exe link . --check
```

- `audit` / `gate` 退出码：`0` 通过（含 advisory）、`1` BLOCKED 或 UNKNOWN、`2` 用法/执行错误；`badge` 是渲染器，成功生成即 `0`。
- `evidence` 是只读投影器：成功产出即 `0`（即使 verdict 是 BLOCKED/UNKNOWN）；坏/缺输入 exit 2；不会重新分析、不会改 verdict/artifacts。
- `studio [PATH] [--port <PORT>]` 起本地 Studio 并打印 URL 与 `assets: <实际选用的资源目录>`：优先 `AUTOATLAS_STUDIO_DIR`；否则先看项目根 `studio\`，
  再看 exe 同目录 `ui\` / `studio\`、父目录 `ui` / `studio\ui`，最后退回源码/当前目录 `studio\`。本 zip 自带 `ui\`，**源码不在也能用**；启动日志可确认 `assets:` 指向你的解压目录。
- `auto-prompt` 默认只读；`--write` 只写 `.autoatlas/auto/prompts/` 草稿；`--apply <ID> --expect-hash <HASH> --yes` 才激活 active prompt。
- `auto-rewrite --approve <ID>:<HASH>` 必须同时匹配当前草稿 hash 与已 apply 的 active prompt hash，且证据未过期，否则 exit 2、不启动 agent；
  始终隔离、有上限、`--run-commands` 仅显式 opt-in。**`auto-rewrite` 是本地人工工具，CI 不应调用**。
- **C3 未实现**：`auto-prompt` / `auto-rewrite` 不调用任何 LLM、网络模型或生成式 API；不存在「外部 LLM 改写/润色 prompt」。
- CLI 归档**不包含** demo 仓库；请对你自己的项目运行，或用 `git clone` 源码仓库获取 `examples/`。
- `rewrite` 是 **agent-agnostic** runner（把 prompt 写入 stdin，调用你提供的 coding-agent CLI，并在隔离副本/快照保护下重验）；**不内置 LLM**，
  真实 Claude Code / Codex 未在本发布实测（测试用 Node 假 agent）。
- `--run-commands` / `--sarif` 等 opt-in 选项需要你明确传入；默认静态评估。

### AutoAtlas Studio（桌面端，手动 zip）

```powershell
Expand-Archive .\releases\v0.3.0\AutoAtlas-Studio-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-Studio -Force
.\AutoAtlas-Studio\autoatlas-desktop.exe D:\path\to\your\project
```

- **必须把项目根目录作为参数传入**（或设置环境变量 `AUTOATLAS_PROJECT_ROOT`）。不带参数时桌面壳会回退到编译机上的 `examples/polyglot-demo` 路径，在别的机器上通常不可用。
- 保持 `WebView2Loader.dll`、`ui\`（`index.html`、`style.css`、`app.js`、`demo-state.js`）与 `autoatlas-desktop.exe` 同目录；解压整个 zip 即可，**不要只拷贝 exe**。
- 需要 **Microsoft Edge WebView2 Runtime**（Windows 11 通常自带；缺失时从 Microsoft 安装）。
- 无边框窗口：顶栏空白处拖动、双击最大化、右上角自绘最小化/最大化/关闭；支持文件打开/编辑/保存（baseHash 409 冲突对话框、备份历史与恢复）、结构策略与计划编译、
  Prompt 任务、执行改写对话框。
- **本版新增的 Studio 能力**：模块卡片审计徽标（blocked/advisory/pass/unknown/not_run + finding 数）；只读证据链 Inspector（模块 → finding → 证据事件、gaps、未记录提示）；
  run 选择器与真实 before/after（verdict/blocking/advisory/findings/changedFiles；旧 run 无快照显示 not recorded，不编造 diff）；
  模块级人工审阅（approved/rejected/needs_work/unreviewed + note，存 `.autoatlas/reviews.json`，**只记录、不改 verdict/findings**）。
- 无安装器、无单实例、无自动更新、无代码签名；不会自动修改你的源码，除非你在「执行改写」里显式选择原位模式并确认（失败/违规会回滚）。

## 本次刷新（2027-01-01）与上一快照（2026-12-31）

| | 上一快照 f364ecc | 刷新 995dc91（01:42，已取代） | **当前：995dc91 + ui hotfix（01:49）** |
|---|---|---|---|
| 测试 | 226 passed | 267 passed / 0 failed（17.1s） | **267 passed / 0 failed（50.0s，含 hotfix 复跑）** |
| CLI zip | 2,854,614 B · `e9842419…ac200217` | 3,128,476 B · `fb5a0d20…c7af0ef9` | **3,260,659 B · `fe169f95…6e518da0`** |
| Studio zip | 13,404,780 B · `11c758f8…e4451cfd` | 14,460,043 B · `bac8d499…de4e4dc2` | **14,592,764 B · `8b521b89…74d74fbf`** |
| `atlas.exe` | 8,851,011 B · `6cf0d81f…a6344799` | 9,823,582 B · `c7a8bc9c…31b3c1d1` | **9,824,606 B · `3b9d0c31…df59be32`** |
| `autoatlas-desktop.exe` | 33,730,191 B · `a59ddbab…4174ad9c` | 35,414,086 B · `84bd2bb5…96b6e1ed` | **35,414,734 B · `f61663f6…b402d50d`** |
| zip 内 `ui/` | 无 | 无（缺口） | **有（index.html / style.css / app.js / demo-state.js）** |

新增：`atlas evidence`（A3）、Studio 审计画布/证据链（B1/B2）、run before-after（B3）、人审记录（B4）、`atlas auto-prompt` 与 `atlas auto-rewrite`（C1/C2/C4）。
变更：manifest / latest 的 `tag` 统一为 `v0.3.0-preview`（对齐 GitHub Release；旧 manifest 写的是 `v0.3.0`）。分发目录仍是 `releases/v0.3.0`，资产文件名不变。
**release-hotfix（01:49）**：两个 zip 根加 `ui/` 4 个静态资源（与源码 `studio/` 逐字节一致）；`src/studio.rs::find_studio_dir` 优先解析 exe 同目录 `ui\`；
重新构建 CLI / desktop release 并重算全部哈希；`manifest.json` 的 `source.note` 与 `build.hotfix` 注明 “release-hotfix: Studio UI assets bundled”，`source.commit` 仍为 `995dc91…`（lead 提交后更新为新 main）。
详见 [CHANGELOG.md](CHANGELOG.md) 与 [RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)。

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
   ├─ latest.json             机器可读最新版本指针
   └─ v0.3.0/
      ├─ AutoAtlas-CLI-v0.3.0-windows-x64.zip
      ├─ AutoAtlas-Studio-v0.3.0-windows-x64.zip
      ├─ SHA256SUMS.txt      zip 的权威 SHA-256
      ├─ manifest.json      版本/产物/解包后二进制哈希/来源/限制
      └─ RELEASE_NOTES.md   本版本说明
```

> `ui/` 在**两个 zip 的根目录**里（不在 dist 目录单独存放）：`ui/index.html`、`ui/style.css`、`ui/app.js`、`ui/demo-state.js`。解压后即 `atlas.exe` 同目录（或安装后的 `bin\ui\`）与 `autoatlas-desktop.exe` 同目录（或安装后的 `studio\ui\`）。

## 来源与可复现性

- 构建快照：源码仓库 <https://github.com/APImonO/AutoAtlas>，commit `995dc91685249a6d15d1dc7f1fcbe67700fbc7b3`（main，2027-01-01；GitHub Release tag `v0.3.0-preview`）
  **+ release-hotfix**（`src/studio.rs::find_studio_dir`：优先 exe 同目录 `ui\`；构建时未提交，lead 随后提交为新 main）。
  `cargo test` 267 passed / 0 failed（含 hotfix 源码复跑 50.0s）；Apache-2.0。以该 commit + 产物 SHA-256 标识。
- CLI 由源码 `cargo build --release` 生成（`atlas.exe` v0.3.0，rustc/cargo 1.101.0 GNU）；Studio 由 `cargo build --release --manifest-path desktop/Cargo.toml` 生成。
  解包后的 CLI zip / Studio zip 放在 `%TEMP%` 独立目录（demo 用副本、cwd 不在源码、`AUTOATLAS_STUDIO_DIR` 未设）实跑：`atlas studio` 与桌面壳的 `assets:` 均指向解包目录的 `ui`，
  `/app.js`、`/style.css`、`/demo-state.js` 200 且 SHA 与包内一致；桌面窗口/健康检查/`__TAURI__` 正常，退出后端口释放。
- 解包后 `atlas.exe --version` → `atlas 0.3.0`；`auto-prompt --help` / `auto-rewrite --help` / `evidence --help` exit 0；`evidence --json` demo → 25 nodes / 10 evidence / 1 gap / 5 unknowns；demo 只读实跑见 RELEASE_NOTES。
- 本仓库**不含源码**；版本内容/已知限制以本仓库 `RELEASE_NOTES.md` 与源码仓库文档为准。

## 发布流程（后续版本）

1. 在源码仓库更新版本号、构建并实跑验证（CLI `--version`/`audit`；桌面壳窗口 + `/api/health` + 退出）。
2. 新建 `releases/vX.Y.Z/`（preview 通道的 GitHub tag 为 `vX.Y.Z-preview`），放 zip 与各 `README.txt`；重算 `SHA256SUMS.txt` 与 `manifest.json`
   （记录 zip、解包后二进制哈希、大小、构建命令、源码 commit 或说明其缺失）。
3. 更新 `releases/latest.json`、本 README 的版本/下载表、`CHANGELOG.md` 与 `RELEASE_NOTES.md`。
4. 运行 `scripts/verify-release.ps1 -Release vX.Y.Z`；再 `git add` / `git commit` / `git tag vX.Y.Z`。
5. 如推到 GitHub：创建/更新 `vX.Y.Z-preview` Release 并把两个 zip 作为附件上传（附件必须与 `SHA256SUMS.txt` 一致）；
   `SHA256SUMS.txt`、`manifest.json`、`RELEASE_NOTES.md` 也作为附件；LICENSE 与 zip 内 `LICENSE.txt` 一并保持更新。

## 已知限制（本轮 v0.3.0-preview 刷新）

- 仅 **Windows x64**；CLI 与桌面均为未签名的预览构建。无安装器/NSIS/MSI、无自动更新、无单实例、无原生“打开文件夹/最近项目”对话框（桌面版用启动参数传项目根）。
- 桌面壳默认项目根指向构建机路径，分发后**请显式传项目路径**。
- **必须保留 bundled `ui\` 与可执行文件同目录**（CLI：`atlas.exe` 旁；Studio：`autoatlas-desktop.exe` 旁）；解压整个 zip 即可，不要只拷贝 exe。`AUTOATLAS_STUDIO_DIR` 仍可覆盖资源目录。
- **C3 未实现**（无外部 LLM 改写 prompt）；未内置 LLM；`rewrite` / `auto-rewrite` 需你自带 agent CLI；真实 Claude Code/Codex 未实测；无强 sandbox；无 git/PR 自动化；无 token/成本预算。
  `auto-rewrite` 是审批式本地人工工具，CI 不应调用；`auto-prompt` 默认只读，只有显式 `--write` / `--apply ... --yes` 才写。
- 人审只记录不改 verdict；before/after 只保存摘要快照，不保存 patch 文本；旧 run 无快照时显示 not recorded。
- CI 工作流模板 / MCP 工具未在真实 GitHub 托管 runner / 真实 MCP 客户端实测（`gh` token 缺 `workflow` scope 时 workflow 文件未推送）；MCP 仍建议本地受信任客户端使用。
- 一键 `scripts/install.ps1` 在打包后同步出现于源码工作树（01:43，未提交/未推送）；若 raw URL 暂不可用请手动解压 zip。其离线本地安装路径已用含 hotfix 的 zip 实跑通过（装后 `bin\ui\`、`studio\ui\` 均在）；在线 raw URL / 修改 PATH 未测。GitHub Release 附件需维护者上传后与本地哈希一致。
- 质量评估默认静态；`verification.strict` 是显式 opt-in；coverage/mutation 等未内建。
- 许可证：**Apache-2.0**（见 [LICENSE](LICENSE)）；再分发须遵守 Apache-2.0（保留版权与许可证声明、修改文件注明变更等）。第三方依赖保留各自许可证。
