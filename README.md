# AutoAtlas Releases（分发仓库）

本仓库是 **AutoAtlas 的独立分发仓库**，只存放已构建并校验过的发布产物、校验和、下载索引与发布说明。
源码与开发文档在平行的源码仓库：`../AutoAtlas`（本仓库不是源码镜像）。

> **当前版本：v0.3.0-preview（Windows x64，最终刷新 2027-01-01；源码 `636a704`，281 tests，已 push/clean）**
> 本轮新增 **C Studio UI**（Inspector 证据驱动草稿：只读预览 → 显式保存 → 显式 apply → 显式批准 + agent 命令/上限后运行；`/api/auto/*`）、
> **Change Proof MVP**（`atlas proof` / `atlas proof verify`；确定性投影 + 自校验，**不是签名**）、并把最新 Studio 静态资源 **bundled `ui/`** 打进两个 zip
> （`app.js` 372,087 B、`style.css` 158,023 B）。沿袭上轮的证据链 `atlas evidence`、Studio 审计画布 / run before-after / 人审记录、`auto-prompt` / `auto-rewrite`。
> **先前快照**：`995dc91`（267 tests，2027-01-01 01:49）、`f364ecc`（226 tests，2026-12-31）；均已被本包取代。
> 这是一个**预览 / 评估构建**：未代码签名、无 NSIS/MSI 安装器、无自动更新、无单实例；Windows SmartScreen 可能提示未知发布者。
> **许可证：Apache License, Version 2.0（Apache-2.0）**，见 [LICENSE](LICENSE)；两个 zip 内也各带 `LICENSE.txt`。
> 源码：<https://github.com/APImonO/AutoAtlas> · 本分发仓库：<https://github.com/APImonO/AutoAtlas-releases>
> **GitHub Release**：<https://github.com/APImonO/AutoAtlas-releases/releases/tag/v0.3.0-preview>（tag 与 GitHub Release 对齐；
> 本轮刷新后的附件由维护者上传，下载后请以本仓库 `SHA256SUMS.txt` 为准；若页面附件仍为旧包，以本仓库新哈希为准）

## 下载

| 产物 | 内容 | 大小 | SHA-256（前 8 … 后 8） |
|---|---|---:|---|
| [AutoAtlas-CLI-v0.3.0-windows-x64.zip](releases/v0.3.0/AutoAtlas-CLI-v0.3.0-windows-x64.zip) | `atlas.exe` + `ui/`（4 静态资源）+ `README.txt` + `LICENSE.txt` | **3,461,188 B** | `2290f668…6c7d590c` |
| [AutoAtlas-Studio-v0.3.0-windows-x64.zip](releases/v0.3.0/AutoAtlas-Studio-v0.3.0-windows-x64.zip) | `autoatlas-desktop.exe` + `WebView2Loader.dll` + `ui/`（4 静态资源）+ `README.txt` + `LICENSE.txt` | **15,303,114 B** | `a9946839…74bf28b0` |

完整哈希在 [releases/v0.3.0/SHA256SUMS.txt](releases/v0.3.0/SHA256SUMS.txt)；机器可读信息在 [manifest.json](releases/v0.3.0/manifest.json) 与 [releases/latest.json](releases/latest.json)。
发布说明：[releases/v0.3.0/RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)。

解包后二进制（`manifest.json` 亦有记录）：

- CLI `atlas.exe`：**10,531,090 B** · `582cd0425eece5d11de51126e5b17b95be435efca9c772023030dfb968ce358a` · `--version` → `atlas 0.3.0`
- Studio `autoatlas-desktop.exe`：**36,563,661 B** · `4a26d7a9d6430ceb501ddf129e70023ed5f8f079c3555bbc156b041786324b5d`
- Studio 附带 `WebView2Loader.dll`：160,880 B · `86545b66cdb0603bc26b626fb9ad610cb6e71f28d468f5ea66df23b03dda96d5`（未变）
- 两个 zip 的 `ui/`（**bundled Studio 静态资源**，与源码 `studio/` 逐字节一致）：
  - `ui/index.html` 59,434 B · `7fd4a060324ab44e67a3e790ba772abc310c2e3d58e81aae4d9df90795696402`
  - `ui/style.css` **158,023 B** · `a26fec2ea71641d51e6ffdbae984959749019f1453e7d18aaa7b0cb0edc448cb`
  - `ui/app.js` **372,087 B** · `2b99642f125ec50d426017a914ea8c9f60bc661f5503a6eb97263c85d4d33260`
  - `ui/demo-state.js` 39,544 B · `18f906032a1dd7f1ab4611a53e4b321458490ef676034715ef11460a39e59c17`
  （`manifest.json` 的每个 artifact 下也有 `ui[]`）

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
`SHA256SUMS.txt`、`manifest.json`、`RELEASE_NOTES.md` 也会作为 GitHub Release 附件提供（与两个 zip 一起）。

## 安装 / 使用

### 一键安装脚本（推荐）

源码仓库（main `636a704`）提供 **`scripts/install.ps1`**：

```powershell
irm https://raw.githubusercontent.com/APImonO/AutoAtlas/main/scripts/install.ps1 | iex
```

脚本默认针对 GitHub Release `v0.3.0-preview` 下载 zip 与 `SHA256SUMS.txt`，先校验后解包到 `%LOCALAPPDATA%\AutoAtlas`
（`bin\atlas.exe` + `bin\ui\`、`studio\autoatlas-desktop.exe` + `studio\ui\`），并把 `bin` 加入用户 PATH（可用 `-NoPath` 跳过）。
支持 `-InstallDir <dir>`、`-NoPath`、`-SkipCli` / `-SkipStudio`，以及离线 `-FromDirectory .\releases\v0.3.0`（本仓库校验过的本地文件）。
若 raw URL 暂不可用，请按下面手动解压。离线安装测试 `scripts/test-install.ps1 -FromDirectory <dist>\releases\v0.3.0` 见下（90 checks 全过）。

### CLI（`atlas.exe`，手动 zip）

```powershell
Expand-Archive .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-CLI -Force
.\AutoAtlas-CLI\atlas.exe --version            # atlas 0.3.0

# 零配置一次看结果（在你要检查的仓库里）
.\AutoAtlas-CLI\atlas.exe audit .
.\AutoAtlas-CLI\atlas.exe audit . --json > audit.json
.\AutoAtlas-CLI\atlas.exe badge --from-json audit.json --out badge.svg

# 证据链（只读投影；不跑 commands / 不改 verdict）
.\AutoAtlas-CLI\atlas.exe evidence . --json

# 启动浏览器版 Studio（使用 exe 同目录 bundled ui\；默认端口 4317）
.\AutoAtlas-CLI\atlas.exe studio . --port 4337

# Change Proof（本轮新增；只读投影 + 自校验，不是签名）
.\AutoAtlas-CLI\atlas.exe proof .                 # 取最新 run 生成 proof；--run <ID> 指定；--json / --out <file>
.\AutoAtlas-CLI\atlas.exe proof verify <FILE>     # exit 0 合法 / 1 无效或篡改 / 2 不可读或用法错误

# 证据驱动草稿：默认只读预览；--write 只写草稿；--apply 需人工确认
.\AutoAtlas-CLI\atlas.exe auto-prompt .
.\AutoAtlas-CLI\atlas.exe auto-prompt . --write
.\AutoAtlas-CLI\atlas.exe auto-prompt . --apply <ID> --expect-hash <HASH> --yes
# 审批式本地改写（必须显式 --approve <ID>:<HASH>；需自带 agent CLI；CI 不要调用）
.\AutoAtlas-CLI\atlas.exe auto-rewrite . --approve <ID>:<HASH> --agent-cmd "<your-agent-command>"

# 其他主要入口（详见源码仓库 README / docs/USAGE.md）
.\AutoAtlas-CLI\atlas.exe gate . --quiet
.\AutoAtlas-CLI\atlas.exe prompt . --goal "..." --module <module>
.\AutoAtlas-CLI\atlas.exe fix-prompt . --print
.\AutoAtlas-CLI\atlas.exe rewrite . --agent-cmd "<your-agent-command>" --max-attempts 3
.\AutoAtlas-CLI\atlas.exe link . --check
```

- `audit` / `gate` 退出码：`0` 通过（含 advisory）、`1` BLOCKED 或 UNKNOWN、`2` 用法/执行错误；`badge` 是渲染器，成功生成即 `0`。
- `evidence` 是只读投影器：成功产出即 `0`（即使 verdict 是 BLOCKED/UNKNOWN）；坏/缺输入 exit 2；不会重新分析、不会改 verdict/artifacts。
- `proof` 是只读投影器（唯一写入是显式 `--out`）；`proof verify` 只查结构/内部一致性/proofHash：**self-integrity only，不是密码学签名、不是来源证明、不重新验证事实为真**。
- `studio [PATH] [--port <PORT>]` 起本地 Studio 并打印 URL 与 `assets: <实际选用的资源目录>`：优先 `AUTOATLAS_STUDIO_DIR`；否则先看项目根 `studio\`，
  再看 exe 同目录 `ui\` / `studio\`、父目录 `ui` / `studio\ui`，最后退回源码/当前目录 `studio\`。本 zip 自带 `ui\`，**源码不在也能用**。
- `auto-prompt` 默认只读；`--write` 只写 `.autoatlas/auto/prompts/` 草稿；`--apply <ID> --expect-hash <HASH> --yes` 才激活 active prompt。
- `auto-rewrite --approve <ID>:<HASH>` 必须同时匹配当前草稿 hash 与已 apply 的 active prompt hash，且证据未过期，否则 exit 2、不启动 agent；
  始终隔离、有上限、`--run-commands` 仅显式 opt-in。**`auto-rewrite` 是本地人工工具，CI 不应调用**。
- **C3 未实现**：`auto-prompt` / `auto-rewrite` / `proof` 不调用任何 LLM、网络模型或生成式 API。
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
- 无边框窗口：顶栏空白处拖动、双击最大化、右上角自绘最小化/最大化/关闭；文件打开/编辑/保存（baseHash 409 冲突对话框、备份历史与恢复）、
  结构策略与计划编译、Prompt 任务、执行改写对话框。
- **本轮新增 C Studio UI**：Inspector 证据节之后出现 **`#auto-section`（证据驱动草稿 / Auto Rewrite）**——证据加载并选中模块后自动只读预览
  `POST /api/auto/draft {write:false}`（显示 id/hash/evidenceHash/blockers/scope/gaps/unknowns/完整 prompt）；显式「保存草稿」只写 `.autoatlas/auto/prompts/`；
  显式 apply 才复制到 active prompt；要运行必须**显式勾选批准 + 填 agent 命令与上限**，再 `POST /api/auto/rewrite`；默认不写盘、不跑 agent；无 LLM。
- 之前的 Studio 能力（B1–B4 等）：模块卡片审计徽标（blocked/advisory/pass/unknown/not_run + finding 数）；只读证据链 Inspector；run 选择器与真实 before/after
  （verdict/blocking/advisory/findings/changedFiles；旧 run 无快照显示 not recorded）；模块级人工审阅（approved/rejected/needs_work/unreviewed + note，
  存 `.autoatlas/reviews.json`，**只记录、不改 verdict/findings**）。
- 无 NSIS/MSI 安装器、无单实例、无自动更新、无代码签名；不会自动修改你的源码，除非你在「执行改写」里显式选择原位模式并确认（失败/违规会回滚）。

### Change Proof MVP（本轮新增，CLI）

```powershell
.\AutoAtlas-CLI\atlas.exe proof . --out proof.json          # 取最新 run；--run <ID> 可指定
.\AutoAtlas-CLI\atlas.exe proof . --json > proof.json
.\AutoAtlas-CLI\atlas.exe proof verify proof.json           # exit 0 合法；1 无效/被篡改；2 不可读/用法错误
```

- `atlas proof` 把一次已记录 rewrite run 的事实（outcome/verdict、before-after 证据快照、改动文件、SCOPE、预算、命令、gaps、prompt 记录摘要）投影为
  确定性 `autoatlas.change_proof` v1 JSON；**不跑 agent/命令、不重新分析源码、不改 artifacts**。
- `atlas proof verify` **只证明文件自身结构/内部一致性与 proofHash 未被无意改动**；**不是签名、不是来源/身份证明、不重新验证记录事实为真**。
- 详见源码 `docs/CHANGE_PROOF.md`。

## 本次刷新历史（2027-01-01）

| | 上一快照 f364ecc | 995dc91 首轮（01:42） | + ui hotfix（01:49，267 tests） | **最终包 636a704（当前，281 tests）** |
|---|---|---|---|---|
| 测试 | 226 passed | 267 passed / 0 failed | 267 passed / 0 failed | **281 passed / 0 failed**（27 result 行） |
| CLI zip | 2,854,614 B · `e9842419…ac200217` | 3,128,476 B · `fb5a0d20…c7af0ef9` | 3,260,659 B · `fe169f95…6e518da0` | **3,461,188 B · `2290f668…6c7d590c`** |
| Studio zip | 13,404,780 B · `11c758f8…e4451cfd` | 14,460,043 B · `bac8d499…de4e4dc2` | 14,592,764 B · `8b521b89…74d74fbf` | **15,303,114 B · `a9946839…74bf28b0`** |
| `atlas.exe` | 8,851,011 B · `6cf0d81f…a6344799` | 9,823,582 B · `c7a8bc9c…31b3c1d1` | 9,824,606 B · `3b9d0c31…df59be32` | **10,531,090 B · `582cd042…68ce358a`** |
| `autoatlas-desktop.exe` | 33,730,191 B · `a59ddbab…4174ad9c` | 35,414,086 B · `84bd2bb5…96b6e1ed` | 35,414,734 B · `f61663f6…b402d50d` | **36,563,661 B · `4a26d7a9…86324b5d`** |
| zip 内 `ui/app.js` | — | — | 336,155 B · `2a2aff71…906cdd54` | **372,087 B · `2b99642f…d4d33260`** |
| zip 内 `ui/style.css` | — | — | 144,289 B · `b2d306ad…6e77fd73` | **158,023 B · `a26fec2e…edc448cb`** |

- 最终轮新增：**C Studio UI**（`/api/auto/draft|apply|rewrite` + Inspector `#auto-section`）、**Change Proof MVP**（`atlas proof` / `proof verify`，`tests/proof.rs` 13）、
  `tests/studio_evidence.rs` 5→6、安装/使用文档与 `scripts/install.ps1` / `test-install.ps1`。
- 上轮（`995dc91`）新增：`atlas evidence`、B1/B2 审计画布、B3 before/after、B4 人审、`auto-prompt` / `auto-rewrite`；hotfix 轮修复 zip 缺 `ui/` 的缺口并让 `studio.rs::find_studio_dir` 优先 exe 同目录 `ui\`。
- `tag` 统一为 `v0.3.0-preview`（对齐 GitHub Release）；分发目录仍 `releases/v0.3.0`，资产文件名不变。
- 详见 [CHANGELOG.md](CHANGELOG.md) 与 [RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)。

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
      ├─ manifest.json      版本/产物/解包后二进制哈希/ui[]/来源/限制
      └─ RELEASE_NOTES.md   本版本说明
```

> `ui/` 在**两个 zip 的根目录**里（不在 dist 目录单独存放）：`ui/index.html`、`ui/style.css`、`ui/app.js`、`ui/demo-state.js`。
> 解压后即 `atlas.exe` 同目录（或安装后的 `bin\ui\`）与 `autoatlas-desktop.exe` 同目录（或安装后的 `studio\ui\`）。

## 来源与可复现性

- 构建快照：源码仓库 <https://github.com/APImonO/AutoAtlas>，commit `636a704481aa05ab6b2ed0d2f8a1e3689e3e4d66`（main，2027-01-01；已 push，工作树 clean；GitHub Release tag `v0.3.0-preview`）。
  `cargo test` 281 passed / 0 failed；Apache-2.0。以该 commit + 产物 SHA-256 标识。
- CLI 由源码 `cargo build --release` 生成（`atlas.exe` v0.3.0，rustc/cargo 1.101.0 GNU）；Studio 由 `cargo build --release --manifest-path desktop/Cargo.toml` 生成。
- 解包后的 CLI / Studio zip 放在 `%TEMP%` 独立目录（demo 用副本、cwd 不在源码、`AUTOATLAS_STUDIO_DIR` 未设）实跑：`atlas studio` 与桌面壳的 `assets:` 均指向解包目录的 `ui`；
  `/`、`/app.js`、`/style.css`、`/demo-state.js` 200 且 SHA 与包内一致；`POST /api/auto/draft {write:false}` 200 且 `written=false`；桌面 `#auto-section` 自动 preview；退出后端口释放。
- 离线 `scripts/test-install.ps1 -FromDirectory dist\releases\v0.3.0` → **ALL PASS: 90 checks passed**（exit 0）。
- 解包后 `atlas.exe --version` → `atlas 0.3.0`；`proof --help` / `proof verify --help` / `auto-prompt --help` / `auto-rewrite --help` / `evidence --help` exit 0；详见 RELEASE_NOTES。
- 本仓库**不含源码**；版本内容/已知限制以本仓库 `RELEASE_NOTES.md` 与源码仓库文档为准。

## 发布流程（后续版本）

1. 在源码仓库更新版本号、构建并实跑验证（CLI `--version`/`audit`/`proof --help`；桌面壳窗口 + `/api/health` + 退出）。
2. 新建 `releases/vX.Y.Z/`（preview 通道的 GitHub tag 为 `vX.Y.Z-preview`），放 zip 与各 `README.txt`；重算 `SHA256SUMS.txt` 与 `manifest.json`
   （记录 zip、解包后二进制 + `ui[]` 哈希、大小、构建命令、源码 commit）。
3. 更新 `releases/latest.json`、本 README 的版本/下载表、`CHANGELOG.md` 与 `RELEASE_NOTES.md`。
4. 运行 `scripts/verify-release.ps1 -Release vX.Y.Z`；离线 `scripts/test-install.ps1 -FromDirectory <dist>\releases\vX.Y.Z`；再 `git add` / `git commit` / `git tag vX.Y.Z`。
5. 如推到 GitHub：创建/更新 `vX.Y.Z-preview` Release 并把两个 zip 作为附件上传（附件必须与 `SHA256SUMS.txt` 一致）；
   `SHA256SUMS.txt`、`manifest.json`、`RELEASE_NOTES.md` 也作为附件；LICENSE 与 zip 内 `LICENSE.txt` 一并保持更新。

## 已知限制（本轮 v0.3.0-preview 最终刷新）

- 仅 **Windows x64**；CLI 与桌面均为未签名的预览构建。无 NSIS/MSI 安装器、无自动更新、无单实例、无原生“打开文件夹/最近项目”对话框（桌面版用启动参数传项目根）；一键安装脚本是 `scripts/install.ps1`。
- 桌面壳默认项目根指向构建机路径，分发后**请显式传项目路径**。
- **必须保留 bundled `ui\` 与可执行文件同目录**（CLI：`atlas.exe` 旁；Studio：`autoatlas-desktop.exe` 旁）；解压整个 zip 即可，不要只拷贝 exe。`AUTOATLAS_STUDIO_DIR` 仍可覆盖资源目录。
- **Change Proof 是 self-integrity only**：不是密码学签名、不是来源/身份证明、不重新执行验证、不证明记录事实为真。
- **C3 未实现**（无外部 LLM 改写 prompt）；未内置 LLM；`rewrite` / `auto-rewrite` 需你自带 agent CLI；真实 Claude Code/Codex 未实测；无强 sandbox；无 git/PR 自动化；无 token/成本预算。
  `auto-rewrite` 是审批式本地人工工具，CI 不应调用；`auto-prompt` 默认只读，只有显式 `--write` / `--apply ... --yes` 才写；Studio 的 C UI 默认只读预览、显式批准才运行。
- 人审只记录不改 verdict；before/after 只保存摘要快照，不保存 patch 文本；旧 run 无快照时显示 not recorded。
- CI 工作流模板 / MCP 工具未在真实 GitHub 托管 runner / 真实 MCP 客户端实测；MCP 仍建议本地受信任客户端使用。
- 本轮 release 桌面实测覆盖页面加载、`#auto-section` 自动预览、`POST /api/auto/draft` 只读 200 与退出；完整「保存→apply→批准→运行 fake agent」交互 E2E 由源码测试/stub/E2E 记录支持，未在 release 桌面逐键点完。
- 安装已实测：离线 `test-install.ps1` **90 checks 通过**；在线 `scripts/install.ps1 -InstallDir <TEMP> -NoPath`（经 GitHub raw + Release 最终包）exit 0、约 10s，校验得到 CLI `2290f668…c7d590c` / Studio `a9946839…bf28b0`，安装后 `bin\ui` / `studio\ui` 齐全、`atlas --help` 含 `proof`/`auto-*`/`evidence`。GitHub Release 的 5 个附件 digest 已与本地 dist 逐一核对一致；上传传播窗口内若 SHA256 不匹配，安装器会 fail-closed 拒绝（未解压/不改已有安装）。
- 质量评估默认静态；`verification.strict` 是显式 opt-in；coverage/mutation 等未内建。
- 许可证：**Apache-2.0**（见 [LICENSE](LICENSE)）；再分发须遵守 Apache-2.0（保留版权与许可证声明、修改文件注明变更等）。第三方依赖保留各自许可证。
