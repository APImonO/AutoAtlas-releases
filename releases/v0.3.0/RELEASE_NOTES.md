# AutoAtlas v0.3.0-preview — Release Notes

- **发布日期**：2027-01-01（Asia/Shanghai，本次刷新构建；首个 preview 快照为 2026-12-31）
- **平台**：Windows x64
- **通道**：preview / 评估版（未代码签名）
- **来源**：源码仓库 <https://github.com/APImonO/AutoAtlas>，commit `995dc91685249a6d15d1dc7f1fcbe67700fbc7b3`（main，2027-01-01）
- **Release tag**：`v0.3.0-preview`（与 GitHub Release 对齐；分发目录仍为 `releases/v0.3.0`，资产文件名不变）
- **前一快照**：commit `f364ecc`（226 tests，2026-12-31）。**本次刷新后的哈希以下表为准**；若 GitHub 附件仍是旧包，请以本仓库 `SHA256SUMS.txt` 为准，维护者会上传刷新后的附件。

## 本次刷新新增（相对 2026-12-31 首个 preview）

- **证据链 `atlas evidence`（A3）**：只读投影现有 `.autoatlas` artifacts 为 `autoatlas.evidence` v1
  （root → module → finding → evidence events；`evidence[]` / `gaps[]` / `unknowns[]`）。不跑 commands、不重分析源码、不改 verdict；
  成功即 exit 0（即使 verdict 为 BLOCKED/UNKNOWN），坏/缺输入 exit 2。`--run <id>` 加 attempt 节点；
  有真实 `before/after` 证据快照时为 `attempt_before_after` 对比，旧 run 没有快照时回退相邻 attempt 序列，**不伪造 diff**。
  本构建对 demo 只读实跑：25 nodes / 10 evidence / 1 gap / 5 unknowns。
- **Studio 审计画布与证据链（B1/B2）**：模块卡片带审计徽标（blocked / advisory / pass / unknown / not_run + finding 数）；
  Inspector 以原生可折叠控件展示 模块 → finding → 证据事件，含 gaps、空态/错误重试与明确的「未记录」提示。
- **Studio run 选择器 + 真实 before/after（B3）**：选择当前审计或某个 rewrite run；新 run 在 `attempts[].before/after`
  记录真实 EvidenceSnapshot（verdict / blocking / advisory / findings 摘要 / changedFiles / verificationComplete），
  界面展示真实对比；旧 run 无快照则标为 not recorded，不编造 diff/patch。
- **人工审阅（B4）**：模块级四态 `approved / rejected / needs_work / unreviewed` + note，写入 `.autoatlas/reviews.json`，
  并合并进 evidence 节点；**只记录、不改 gate verdict / findings**。`reviews.json` 损坏时产生 `reviews_unreadable` gap。
  记录仅在点击保存时写入。
- **证据驱动提示词与审批式改写（C1/C2/C4）**：
  - `atlas auto-prompt`：确定性、证据驱动的修复 prompt 草稿；**默认只读**（不写文件、不跑 agent、不跑验证）。
    `--write` 只写 `.autoatlas/auto/prompts/<ID>.md|json` 草稿，不动 active prompts；
    `--apply <ID> --expect-hash <HASH> --yes` 才把审阅过的草稿复制为 active prompt（唯一激活路径）。
  - `atlas auto-rewrite --approve <ID>:<HASH>`：批准值必须同时匹配当前草稿 hash 与已 apply 的 active prompt hash，
    且 evidence 仍新鲜；否则 **exit 2 且不启动 agent**。始终隔离（无 in-place、禁止 out-of-scope），
    有 attempts / 总时长 / 改动文件数硬上限；`--run-commands` 仅显式 opt-in。**这是本地人工工具，CI 不应调用**。
  - **C3 未实现**：`auto-prompt` / `auto-rewrite` 不调用任何 LLM、网络模型或生成式 API；不存在「外部 LLM 改写/润色 prompt」。

## 下载与哈希

| 文件 | 字节 | SHA-256 |
|---|---:|---|
| `AutoAtlas-CLI-v0.3.0-windows-x64.zip` | 3,128,476 | `fb5a0d20a482d762cd5ce463b562a528cabdef2711ac13d225e3d1a8c7af0ef9` |
| `AutoAtlas-Studio-v0.3.0-windows-x64.zip` | 14,460,043 | `bac8d499ec43a17f10767e087a1331fafb89709bb49042eee6fb4d98de4e4dc2` |

解包后二进制（也记录在 `manifest.json`）：

- CLI `atlas.exe`：**9,823,582 bytes** · SHA-256 `c7a8bc9cbaaf614341d2ebc0e492a2bf9b541dd58046d07c80cd37f731b3c1d1` · `--version` → `atlas 0.3.0`
- Studio `autoatlas-desktop.exe`：**35,414,086 bytes** · SHA-256 `84bd2bb5f8aabbb11a973c9e1ed5f4506319970cf9b34d313301787296b6e1ed`
- Studio 附带 `WebView2Loader.dll`：160,880 bytes · SHA-256 `86545b66cdb0603bc26b626fb9ad610cb6e71f28d468f5ea66df23b03dda96d5`

校验（`SHA256SUMS.txt` 覆盖两个 zip；也作为 GitHub Release 附件提供）：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-release.ps1 -Release v0.3.0
# 或手工：
Get-FileHash .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -Algorithm SHA256
Get-Content .\releases\v0.3.0\SHA256SUMS.txt
```

## 安装

**方式 A：一键安装脚本（推荐，若已入库）** —— 源码仓库维护 `scripts/install.ps1`：

```powershell
irm https://raw.githubusercontent.com/APImonO/AutoAtlas/main/scripts/install.ps1 | iex
```

> 该脚本由另一项工作同步编写：本机源码工作树在 2027-01-01 01:43 出现 `scripts/install.ps1`（打包时尚未包含，当时也未提交/推送）。
> 若上面的 URL 暂时 404，请使用方式 B 手动解压。脚本默认针对 GitHub Release `v0.3.0-preview`，先校验 `SHA256SUMS.txt` 再安装；
> 支持 `-FromDirectory .\releases\v0.3.0` 离线安装与 `-InstallDir <dir> -NoPath` 自定义目录。

**方式 B：手动使用 zip（本发布实际校验过的路径）**

```powershell
Expand-Archive .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-CLI -Force
.\AutoAtlas-CLI\atlas.exe --version            # atlas 0.3.0
.\AutoAtlas-CLI\atlas.exe audit .

Expand-Archive .\releases\v0.3.0\AutoAtlas-Studio-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-Studio -Force
.\AutoAtlas-Studio\autoatlas-desktop.exe D:\path\to\your\project   # 必须传项目路径（或设 AUTOATLAS_PROJECT_ROOT）
```

## CLI 包内容

- `atlas.exe`：AutoAtlas CLI v0.3.0（本快照 267 tests）
- `README.txt`：解包后最短使用说明（含 `evidence` / `auto-prompt` / `auto-rewrite` 新命令与限制）
- `LICENSE.txt`：Apache License 2.0 完整条款

本包**不包含 demo 仓库 / 源码**。快速验证（解包后实跑，exit 0）：

```powershell
.\atlas.exe --version                       # atlas 0.3.0
.\atlas.exe auto-prompt --help              # exit 0
.\atlas.exe auto-rewrite --help             # exit 0，含 --approve 说明
.\atlas.exe evidence --help                 # exit 0
.\atlas.exe evidence . --json               # 只读证据链；成功即 0
.\atlas.exe auto-prompt .                   # 只读预览：只打印草稿，不写任何文件
```

主要命令：`audit`、`badge`、`analyze`、`assess`、`gate`、`evidence`、`auto-prompt`、`auto-rewrite`、`prompt`、`fix-prompt`、
`rewrite`、`link`、`studio`、`mcp`、`baseline`。`audit` / `gate` 退出码：`0` 通过（含 advisory）、`1` BLOCKED 或 UNKNOWN、`2` 用法/执行错误。

## Studio 包内容

- `autoatlas-desktop.exe`（Tauri 2 桌面壳，内嵌 Studio server；无边框窗口）
- `WebView2Loader.dll`（**必须与 exe 同目录**）
- `README.txt`
- `LICENSE.txt`（Apache-2.0 完整条款）

前置：Windows 10/11 x64 + Microsoft Edge WebView2 Runtime（Windows 11 通常自带）。
启动时**必须传项目路径**；无参时回退到编译机上的 `examples/polyglot-demo` 路径，分发机器上通常不存在。

本版 Studio 累积能力：文件打开/编辑/保存（baseHash 409 冲突对话框、每文件 20 份备份、历史版本/恢复、查找替换）、
结构画布与策略/计划哈希归档、Prompt 任务、执行改写对话框与结果面板、**审计徽标与只读证据链 Inspector、
run 选择器与真实 before/after 对比、模块级人工审阅（只记录）**；菜单/可调边栏/浮窗拖动；Tauri 桌面窗口控制。

## 本版其余内容（累积，沿自首个 preview）

- **入口层**：`atlas audit`、`atlas badge`（确定性 SVG，`--out` / `--from-json` / stdin / UTF-16 BOM）、AI-PR Guardian 文档与 workflow 示例。
- **分析与门禁**：7 语言家族 adapter（TS/JS、Python、Java/Kotlin、C/C++、Go、Rust、C#）；TS `tsconfig/jsconfig` 别名；
  cycles / boundary / unresolved / largeFile / secret 等规则；`verification.strict` 与 required evidence coverage；
  外部命令 gates（`--run-commands`）、SARIF 导入（`--sarif`）；structure policy（forbid/allow/lock）；planHash/baseCommit 归档。
- **导入置信度**：注释/字符串里的假 import 不再产生依赖；仅 High unresolved 走原 block 逻辑，Medium/Low 默认 advisory。
- **Auto Rewrite（`atlas rewrite`）**：agent-agnostic 闭环（Gate → Fix Prompt → Agent → 重验 → 重试），隔离副本 /
  `--in-place` 快照回滚，Trust Guard（policy/baseline/structure-policy、SCOPE、预算），`--sarif` 输入快照。
- **接入**：MCP stdio server（10 工具）、`atlas link` CLI（AGENTS/CLAUDE/.cursor managed block，`--check`/dry-run）、CI 模板。

## 测试 / 验证快照（2027-01-01，本机实跑）

- `cargo test`（源码 HEAD `995dc91`）：**267 passed / 0 failed**（exit 0，17.1s；含 evidence 14、auto_prompt 11、review 3 等）。
- `cargo build --release`（CLI）：exit 0，23.2s → `atlas.exe` 9,823,582 B（01:40:22 +08:00）；`--version` → `atlas 0.3.0`。
- `cargo build --release --manifest-path desktop/Cargo.toml`：exit 0，61.4s → `autoatlas-desktop.exe` 35,414,086 B（01:41:00 +08:00）；
  唯一告警为 GNU ld 的 `.rsrc merge failure: multiple non-default manifests`（不阻断，沿用既有行为）。
- **解包后复验**：zip 内 `atlas.exe` / `autoatlas-desktop.exe` / `WebView2Loader.dll` / `LICENSE.txt` 的 SHA-256 与构建产物 / 源码 `LICENSE` 一致；
  解包后的 `atlas.exe --version`、`auto-prompt --help`、`auto-rewrite --help`、`evidence --help` 均 exit 0。
- **只读功能实跑**（解包后的 atlas.exe 对 `examples/polyglot-demo`）：`evidence --json` exit 0 → 25 nodes / 10 evidence / 1 gap / 5 unknowns；
  `auto-prompt` exit 0 打印草稿并声明 “No files were written”（未产生 `.autoatlas/auto/`，源码工作树无变化）；
  `auto-rewrite` 不带 `--approve` → exit 2（clap 用法错误，未启动任何 agent）。
- **desktop release 实跑**（PID 39860，01:41:28 → 01:41:36）：窗口 `MainWindowTitle = AutoAtlas Studio`、`Responding = True`；
  内嵌 server `127.0.0.1:4317/api/health` → 200 `{"ok":true}`；WebView2 CDP：页面 `readyState = complete`、`document.title = polyglot-demo · AutoAtlas Studio`、
  `window.__TAURI__` 存在、`html.is-desktop`、label `main`、1600×1000 @1.5 DPR；界面顶栏显示当前 commit `995dc91`；
  页面内 `GET /api/evidence` → 200（13,235 B）、`GET /api/runs` → 200；经 Tauri `close()` 退出，**exit code 0**。
- **`scripts/verify-release.ps1 -Release v0.3.0`**：`ALL OK: 2 download(s) match SHA256SUMS.txt (+ manifest)`，exit 0。
- **一键安装脚本离线实跑**（打包后同步出现的 `scripts/install.ps1`，01:44）：`-FromDirectory releases\v0.3.0 -InstallDir <临时目录> -NoPath`
  → exit 0；先校验两个 zip 的 SHA-256 再解包安装；安装后 `bin\atlas.exe --version` → `atlas 0.3.0`，安装文件哈希与构建产物一致；
  `install.json` 记录 `tag=v0.3.0-preview` 与两个资产的 sha256/bytes。未测试在线 raw URL 下载与修改用户 PATH 的路径（`-NoPath` 跳过）。

## 已知限制（请先读）

- **预览构建，未代码签名**：SmartScreen 可能拦截。**无安装器（NSIS/MSI）、无自动更新、无单实例**；桌面多开各自选端口/开窗。
- 桌面壳默认项目路径指向构建机；分发后**必须传项目路径**或设置 `AUTOATLAS_PROJECT_ROOT`。
- **C3 未实现**：没有外部 LLM 改写/润色 prompt，`auto-prompt` / `auto-rewrite` 不调用模型/网络。`auto-rewrite` 需你自带本地 agent CLI
  （prompt 写 stdin）；**真实 Claude Code / Codex 未在本发布实测**，仅测试用 Node 假 agent。**CI 不应调用 auto-rewrite**。
- 无强 sandbox；无 git/PR 自动化；无 token/成本预算；`--in-place` 仅快照恢复（强杀/断电无法回滚）。
- 人审（B4）只记录，不改变 verdict/findings；B3 快照仅摘要、不保存 patch 文本；旧 run 无 before/after 时显示 not recorded。
- 默认静态评估（`verification.strict: false`）；`strict: true` 时 required 命令未测 → UNKNOWN。coverage/mutation/完整语义未内建。
- **CI / AI-PR Guardian workflow 未在 GitHub 托管 runner 实测**（`gh` token 缺 `workflow` scope，workflow 文件未推送）；MCP 只在本地做原始 stdio 测试，
  未在真实 MCP 客户端实测。一键 `scripts/install.ps1` 在打包后（01:43）同步出现于源码工作树，待提交/推送（见「安装」）；其离线本地安装路径已实跑通过，在线 raw URL / 修改用户 PATH 路径未测。
- **许可证：Apache License 2.0**；完整条款见仓库根 `LICENSE` 与各 zip 内 `LICENSE.txt`。第三方依赖保留各自许可证。
- 源码工作树在本次构建时有 6 个未提交的文档修改（`docs/INTEGRATIONS.md`、`docs/TRUST_BENCHMARKS.md`、`docs/launch/*.md`，为他人修正 SHA-267→SHA-256 字样的改动）；
  二进制构建自 HEAD `995dc91`，未包含这些未提交文档改动（仅影响文档，不影响代码）。
- 发布：<https://github.com/APImonO/AutoAtlas-releases/releases>（tag `v0.3.0-preview`）· 源码：<https://github.com/APImonO/AutoAtlas>。
