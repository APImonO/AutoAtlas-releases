# AutoAtlas Releases（分发仓库）

本仓库是 **AutoAtlas 的独立分发仓库**，只存放已构建并校验过的发布产物、校验和、下载索引与发布说明。
源码与开发文档在平行的源码仓库：`../AutoAtlas`（本仓库不是源码镜像）。

> **当前版本：v0.3.0-preview（Windows x64，构建快照 2027-01-01 刷新；源码 `995dc91`，267 tests）**
> 本次刷新用当前 main 重建了 CLI 与 Studio 桌面包：新增证据链（`atlas evidence`）、Studio 审计画布 / run before-after / 人审记录、
> 证据驱动草稿 `auto-prompt` 与审批式 `auto-rewrite`。上一快照为 2026-12-31 的 `f364ecc`（226 tests）。
> 这是一个**预览 / 评估构建**：未代码签名、无安装器（NSIS/MSI）、无自动更新、无单实例；Windows SmartScreen 可能提示未知发布者。
> **许可证：Apache License, Version 2.0（Apache-2.0）**，见 [LICENSE](LICENSE)；两个 zip 内也各带 `LICENSE.txt`。
> 源码：<https://github.com/APImonO/AutoAtlas> · 本分发仓库：<https://github.com/APImonO/AutoAtlas-releases>
> **GitHub Release**：<https://github.com/APImonO/AutoAtlas-releases/releases/tag/v0.3.0-preview>（tag 与 GitHub Release 对齐；
> 本次刷新后的附件由维护者上传，下载后请以本仓库 `SHA256SUMS.txt` 为准；若页面附件仍为旧包，以本仓库新哈希为准）

## 下载

| 产物 | 内容 | 大小 | SHA-256（前 8 … 后 8） |
|---|---|---:|---|
| [AutoAtlas-CLI-v0.3.0-windows-x64.zip](releases/v0.3.0/AutoAtlas-CLI-v0.3.0-windows-x64.zip) | `atlas.exe` + `README.txt` + `LICENSE.txt` | **3,128,476 B** | `fb5a0d20…c7af0ef9` |
| [AutoAtlas-Studio-v0.3.0-windows-x64.zip](releases/v0.3.0/AutoAtlas-Studio-v0.3.0-windows-x64.zip) | `autoatlas-desktop.exe` + `WebView2Loader.dll` + `README.txt` + `LICENSE.txt` | **14,460,043 B** | `bac8d499…de4e4dc2` |

完整哈希在 [releases/v0.3.0/SHA256SUMS.txt](releases/v0.3.0/SHA256SUMS.txt)；机器可读信息在 [manifest.json](releases/v0.3.0/manifest.json) 与 [releases/latest.json](releases/latest.json)。
发布说明：[releases/v0.3.0/RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)。

解包后二进制（`manifest.json` 亦有记录）：

- CLI `atlas.exe`：9,823,582 B · `c7a8bc9cbaaf614341d2ebc0e492a2bf9b541dd58046d07c80cd37f731b3c1d1` · `--version` → `atlas 0.3.0`
- Studio `autoatlas-desktop.exe`：35,414,086 B · `84bd2bb5f8aabbb11a973c9e1ed5f4506319970cf9b34d313301787296b6e1ed`
- Studio 附带 `WebView2Loader.dll`：160,880 B · `86545b66cdb0603bc26b626fb9ad610cb6e71f28d468f5ea66df23b03dda96d5`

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

源码仓库提供 **`scripts/install.ps1`**：

```powershell
irm https://raw.githubusercontent.com/APImonO/AutoAtlas/main/scripts/install.ps1 | iex
```

该脚本由另一项工作同步编写：本机源码工作树在 2027-01-01 01:43 出现 `scripts/install.ps1`（打包时尚未包含，当时也未提交/推送）。
若上面的 URL 暂时 404，或你希望完全可控，请按下面手动解压；两种方式安装的二进制与本页校验和一致。
脚本默认针对 GitHub Release `v0.3.0-preview`，下载 zip 与 `SHA256SUMS.txt` 并先校验后解包；支持 `-InstallDir <dir>`、`-NoPath`、
`-SkipCli` / `-SkipStudio`，以及离线 `-FromDirectory .\releases\v0.3.0`（本仓库校验过的本地文件）。
离线路径已用本次刷新后的 zip 实跑通过（`-NoPath`，exit 0；安装后 `atlas --version` → `atlas 0.3.0`）；在线 raw URL 与修改用户 PATH 的路径未测。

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
- 保持 `WebView2Loader.dll` 与 `autoatlas-desktop.exe` 同目录。
- 需要 **Microsoft Edge WebView2 Runtime**（Windows 11 通常自带；缺失时从 Microsoft 安装）。
- 无边框窗口：顶栏空白处拖动、双击最大化、右上角自绘最小化/最大化/关闭；支持文件打开/编辑/保存（baseHash 409 冲突对话框、备份历史与恢复）、结构策略与计划编译、
  Prompt 任务、执行改写对话框。
- **本版新增的 Studio 能力**：模块卡片审计徽标（blocked/advisory/pass/unknown/not_run + finding 数）；只读证据链 Inspector（模块 → finding → 证据事件、gaps、未记录提示）；
  run 选择器与真实 before/after（verdict/blocking/advisory/findings/changedFiles；旧 run 无快照显示 not recorded，不编造 diff）；
  模块级人工审阅（approved/rejected/needs_work/unreviewed + note，存 `.autoatlas/reviews.json`，**只记录、不改 verdict/findings**）。
- 无安装器、无单实例、无自动更新、无代码签名；不会自动修改你的源码，除非你在「执行改写」里显式选择原位模式并确认（失败/违规会回滚）。

## 本次刷新（2027-01-01）与上一快照（2026-12-31）

| | 上一快照 f364ecc | 本次刷新 995dc91 |
|---|---|---|
| 测试 | 226 passed | **267 passed / 0 failed**（实跑 17.1s） |
| CLI zip | 2,854,614 B · `e9842419…ac200217` | **3,128,476 B · `fb5a0d20…c7af0ef9`** |
| Studio zip | 13,404,780 B · `11c758f8…e4451cfd` | **14,460,043 B · `bac8d499…de4e4dc2`** |
| `atlas.exe` | 8,851,011 B · `6cf0d81f…a6344799` | **9,823,582 B · `c7a8bc9c…31b3c1d1`** |
| `autoatlas-desktop.exe` | 33,730,191 B · `a59ddbab…4174ad9c` | **35,414,086 B · `84bd2bb5…96b6e1ed`** |

新增：`atlas evidence`（A3）、Studio 审计画布/证据链（B1/B2）、run before-after（B3）、人审记录（B4）、`atlas auto-prompt` 与 `atlas auto-rewrite`（C1/C2/C4）。
变更：manifest / latest 的 `tag` 统一为 `v0.3.0-preview`（对齐 GitHub Release；旧 manifest 写的是 `v0.3.0`）。分发目录仍是 `releases/v0.3.0`，资产文件名不变。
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

## 来源与可复现性

- 构建快照：源码仓库 <https://github.com/APImonO/AutoAtlas>，commit `995dc91685249a6d15d1dc7f1fcbe67700fbc7b3`（main，2027-01-01；GitHub Release tag `v0.3.0-preview`）。
  `cargo test` 267 passed / 0 failed；Apache-2.0。以该 commit + 产物 SHA-256 标识。
- CLI 由源码 `cargo build --release` 生成（`atlas.exe` v0.3.0，rustc/cargo 1.101.0 GNU）；Studio 由 `cargo build --release --manifest-path desktop/Cargo.toml` 生成
  （随后用解包出的 release exe 实跑验证窗口/健康检查/退出）。
- 解包后 `atlas.exe --version` → `atlas 0.3.0`；`auto-prompt --help` / `auto-rewrite --help` / `evidence --help` exit 0；demo 只读实跑见 RELEASE_NOTES。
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
- **C3 未实现**（无外部 LLM 改写 prompt）；未内置 LLM；`rewrite` / `auto-rewrite` 需你自带 agent CLI；真实 Claude Code/Codex 未实测；无强 sandbox；无 git/PR 自动化；无 token/成本预算。
  `auto-rewrite` 是审批式本地人工工具，CI 不应调用；`auto-prompt` 默认只读，只有显式 `--write` / `--apply ... --yes` 才写。
- 人审只记录不改 verdict；before/after 只保存摘要快照，不保存 patch 文本；旧 run 无快照时显示 not recorded。
- CI 工作流模板 / MCP 工具未在真实 GitHub 托管 runner / 真实 MCP 客户端实测（`gh` token 缺 `workflow` scope 时 workflow 文件未推送）；MCP 仍建议本地受信任客户端使用。
- 一键 `scripts/install.ps1` 在打包后同步出现于源码工作树（01:43，未提交/未推送）；若 raw URL 暂不可用请手动解压 zip。GitHub Release 附件需维护者上传后与本地哈希一致。
- 质量评估默认静态；`verification.strict` 是显式 opt-in；coverage/mutation 等未内建。
- 许可证：**Apache-2.0**（见 [LICENSE](LICENSE)）；再分发须遵守 Apache-2.0（保留版权与许可证声明、修改文件注明变更等）。第三方依赖保留各自许可证。
