# AutoAtlas v0.3.0-preview — Release Notes（2027-01-01 最终刷新：C Studio UI + Change Proof MVP，281 tests）

- **发布日期**：2027-01-01（Asia/Shanghai；当日最终轮构建。此前 01:49 的 267-test 包已被本包取代）
- **平台**：Windows x64
- **通道**：preview / 评估版（未代码签名）
- **来源**：源码仓库 <https://github.com/APImonO/AutoAtlas>，commit `636a704481aa05ab6b2ed0d2f8a1e3689e3e4d66`（main，2027-01-01；已 push，工作树 clean）
- **Release tag**：`v0.3.0-preview`（与 GitHub Release 对齐；分发目录仍为 `releases/v0.3.0`，资产文件名不变）
- **以前的快照**：`995dc91`（267 tests，2027-01-01 01:49）、`f364ecc`（226 tests，2026-12-31）。**本次哈希以下表为准**；若 GitHub 附件仍是旧包，以本仓库 `SHA256SUMS.txt` 为准，维护者会上传刷新后的附件。

## 本次最终刷新新增（相对 267-test 包 / 995dc91）

### C Studio UI：证据驱动草稿 + 批准式 auto rewrite（`/api/auto/*`）

- Studio Inspector 的证据节之后新增 **`#auto-section`（证据驱动草稿 / Auto Rewrite）**：
  - **只读预览**：证据加载并选中模块后，自动 `POST /api/auto/draft {write:false}`，显示 draft 的 id / hash / evidenceHash /
    blockers / scope / gaps / unknowns 与完整 prompt（确定性，无 LLM）；**默认不写盘、不跑 agent**。
  - **显式保存草稿**：`{write:true}` 只在 `.autoatlas/auto/prompts/` 写 `<id>.md|json`；active prompts 不动。
  - **显式 apply**：`POST /api/auto/apply {id, hash}`（需精确 expect-hash；错误 hash → 400 不写 active）→ 才把草稿复制为
    `.autoatlas/prompts/<id>.md`（唯一激活路径）；不跑 agent。
  - **显式批准并运行**：勾选批准 + 填写 agent 命令与上限（attempts / 总时长 / 改动文件数，可选 `runCommands`）后
    `POST /api/auto/rewrite {approve:"<id>:<hash>", ...}`；批准必须匹配当前草稿与已 apply 的 active prompt，否则 400 且不创建 run；
    始终隔离（无 in-place / 禁止 out-of-scope）、有硬上限。**不勾选 / 不填命令就不会启动任何 run**。
  - 新增/更新路由：`POST /api/auto/draft`、`POST /api/auto/apply`、`POST /api/auto/rewrite`；截图 `studio/screenshots/33-auto-prompt.png`、
    `34-auto-approved-run.png`；源码 README 记录真实 E2E auto-flow 22/22、demo 探针 4/4、stub 38/38。

### Change Proof MVP：`atlas proof` / `atlas proof verify`

- `atlas proof [PATH] [--run <ID>] [--json] [--out <FILE>]`：只读投影一次**已记录**的 rewrite run 为确定性 `autoatlas.change_proof` v1 JSON
  （outcome / verdict、before-after 证据快照、改动文件、SCOPE、预算、命令、evidence gaps、prompt 与 applied 记录摘要）。
  **不跑 agent、不执行 command、不重新分析/评估源码、不修改任何 artifacts**；唯一写入是显式 `--out`；无 `--run` 时取 `startedAt` 最新 run。
- `atlas proof verify <FILE> [--json]`：离线检查 proof 的结构、内部一致性与 `proofHash`；合法 exit 0、被篡改/无效 exit 1、不可读/用法错误 exit 2；只读。
  **self-integrity only**：只证明 JSON 生成后未被无意改动，**不是密码学签名，不是来源/身份证明，也不重新验证记录的事实为真**。
- 新增 `tests/proof.rs` 13 项；文档 `docs/CHANGE_PROOF.md`（`src/proof.rs`、`tests/proof.rs`）。

### 安装 / 使用文档与脚本（随源码 main 提交）

- `scripts/install.ps1`：一键安装（默认从 GitHub Release `v0.3.0-preview` 下载 zip + `SHA256SUMS.txt`，先校验再解包到
  `%LOCALAPPDATA%\AutoAtlas` 的 `bin\` / `studio\`；支持 `-InstallDir`、`-NoPath`、`-SkipCli` / `-SkipStudio`、`-FromDirectory` 离线）；
  `scripts/test-install.ps1`：离线安装端到端测试（90 checks，覆盖校验失败/篡改/回滚/User PATH 不变/安装后 Studio 起服）。
- `docs/INSTALL.md`、`docs/USAGE.md`、`docs/RESULTS_SUMMARY.md`、架构图等文档。

### 其它

- 测试 **267 → 281**（+14）：新增 `tests/proof.rs` 13、`tests/studio_evidence.rs` 5→6（/api/auto 路由的 preview/write/apply + 坏批准拒绝）等；全量 27 个 result 行。
- Studio 前端更新：`app.js` **372,087 B**、`style.css` **158,023 B**（`index.html`、`demo-state.js` 未变）；两个 zip 内的 `ui/` 用最新源码资源。
- 沿袭 267-test 刷新轮的全部内容：`atlas evidence`（只读证据链）、Studio 审计画布 / 证据链（B1/B2）、run 选择器 + 真实 before/after（B3）、
  人审记录（B4，只记录不改 verdict）、`atlas auto-prompt` / `atlas auto-rewrite`（C1/C2/C4）、bundled `ui/`。

## 下载与哈希（最终包）

| 文件 | 字节 | SHA-256 |
|---|---:|---|
| `AutoAtlas-CLI-v0.3.0-windows-x64.zip` | **3,461,188** | `2290f66800345b91adc39af3c442edf17cf9307a541a109125a1d6796c7d590c` |
| `AutoAtlas-Studio-v0.3.0-windows-x64.zip` | **15,303,114** | `a99468393162acb2f5bef140acbc221cdbd3e3c61b1915f9c9674d0b74bf28b0` |

解包后二进制（也记录在 `manifest.json`）：

- CLI `atlas.exe`：**10,531,090 bytes** · SHA-256 `582cd0425eece5d11de51126e5b17b95be435efca9c772023030dfb968ce358a` · `--version` → `atlas 0.3.0`
- Studio `autoatlas-desktop.exe`：**36,563,661 bytes** · SHA-256 `4a26d7a9d6430ceb501ddf129e70023ed5f8f079c3555bbc156b041786324b5d`
- Studio 附带 `WebView2Loader.dll`：160,880 bytes · SHA-256 `86545b66cdb0603bc26b626fb9ad610cb6e71f28d468f5ea66df23b03dda96d5`（未变）
- 两个 zip 的 `ui/`（与源码 `studio/` 逐字节一致；`manifest.json` 每个 artifact 下有 `ui[]`）：
  - `ui/index.html` 59,434 B · `7fd4a060324ab44e67a3e790ba772abc310c2e3d58e81aae4d9df90795696402`
  - `ui/style.css` **158,023 B** · `a26fec2ea71641d51e6ffdbae984959749019f1453e7d18aaa7b0cb0edc448cb`
  - `ui/app.js` **372,087 B** · `2b99642f125ec50d426017a914ea8c9f60bc661f5503a6eb97263c85d4d33260`
  - `ui/demo-state.js` 39,544 B · `18f906032a1dd7f1ab4611a53e4b321458490ef676034715ef11460a39e59c17`

校验：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-release.ps1 -Release v0.3.0
# 或手工：
Get-FileHash .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -Algorithm SHA256
Get-Content .\releases\v0.3.0\SHA256SUMS.txt
```

`SHA256SUMS.txt` 覆盖两个 zip；`manifest.json` 另记录解包后二进制、`ui[]` 的 SHA-256。

## 捆绑的 Studio UI（bundled `ui/`）

- 两个 zip 根均含 `ui/`（仅 4 个静态文件，不含 README/screenshots）。解压后：CLI 为 `atlas.exe` 同目录 `ui\`（一键安装后 `bin\ui\`）；
  Studio 为 `autoatlas-desktop.exe` 同目录 `ui\`（一键安装后 `studio\ui\`）。**不要只拷贝 exe**；解压整个 zip 即可。
- 资源目录解析（`src/studio.rs::find_studio_dir`）：`AUTOATLAS_STUDIO_DIR` 最高优先；否则项目根 `studio\` → exe 同目录 `ui\` / `studio\` →
  父目录 `ui` / `studio\ui` → 源码 `CARGO_MANIFEST_DIR/studio` → cwd `studio\`。**zip-only 安装会优先用解压目录的 `ui\`**，无需源码。
- 启动 `atlas studio <project>` 时 stdout 的 `assets: <目录>` 行会显示实际选用的资源目录，可据此确认。

## 安装

**方式 A：一键安装脚本（源码仓库 `scripts/install.ps1`，已在 main 636a704 中）**

```powershell
irm https://raw.githubusercontent.com/APImonO/AutoAtlas/main/scripts/install.ps1 | iex
```

默认安装到 `%LOCALAPPDATA%\AutoAtlas`（`bin\atlas.exe` + `bin\ui\`、`studio\autoatlas-desktop.exe` + `studio\ui\`），
下载 zip 与 `SHA256SUMS.txt` 并先校验后解包；可 `-InstallDir <dir>`、`-NoPath`、`-SkipCli` / `-SkipStudio`，或离线
`-FromDirectory .\releases\v0.3.0`。若 raw URL 暂不可用，请用方式 B 手动解压。

**方式 B：手动使用 zip（本发布实际校验过的路径）**

```powershell
Expand-Archive .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-CLI -Force
.\AutoAtlas-CLI\atlas.exe --version            # atlas 0.3.0
.\AutoAtlas-CLI\atlas.exe audit .
.\AutoAtlas-CLI\atlas.exe studio D:\path\to\your\project   # 浏览器 Studio UI；使用同目录 ui\

Expand-Archive .\releases\v0.3.0\AutoAtlas-Studio-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-Studio -Force
.\AutoAtlas-Studio\autoatlas-desktop.exe D:\path\to\your\project   # 必须传项目路径（或设 AUTOATLAS_PROJECT_ROOT）
```

## CLI 包内容（zip 根）

- `atlas.exe`：AutoAtlas CLI v0.3.0（本快照 281 tests）
- `ui\index.html`、`ui\style.css`、`ui\app.js`、`ui\demo-state.js`：浏览器版 Studio 的静态资源（bundled，最新）
- `README.txt`：使用说明（bundled ui、`proof` / `evidence` / `auto-prompt` / `auto-rewrite` 与限制）
- `LICENSE.txt`：Apache License 2.0 完整条款

本包**不包含 demo 仓库 / 源码**。快速验证（解包后实跑，exit 0）：

```powershell
.\atlas.exe --version                       # atlas 0.3.0
.\atlas.exe proof --help                    # exit 0；Change Proof MVP
.\atlas.exe proof verify --help             # exit 0；self-integrity only
.\atlas.exe auto-prompt --help              # exit 0
.\atlas.exe auto-rewrite --help             # exit 0，含 --approve 说明
.\atlas.exe evidence --help                 # exit 0
.\atlas.exe auto-prompt .                   # 只读预览：只打印草稿，不写任何文件
.\atlas.exe studio . --port 4337            # assets: <exe dir>\ui
```

主要命令：`audit`、`badge`、`analyze`、`assess`、`gate`、`evidence`、`proof`、`auto-prompt`、`auto-rewrite`、`prompt`、`fix-prompt`、
`rewrite`、`link`、`studio`、`mcp`、`baseline`。`audit` / `gate`：`0` 通过（含 advisory）、`1` BLOCKED 或 UNKNOWN、`2` 用法/执行错误；
`proof verify`：`0` 合法、`1` 无效/篡改、`2` 不可读/用法错误。

## Studio 包内容（zip 根）

- `autoatlas-desktop.exe`（Tauri 2 桌面壳，内嵌 Studio server；无边框窗口）
- `WebView2Loader.dll`（**必须与 exe 同目录**）
- `ui\index.html`、`ui\style.css`、`ui\app.js`、`ui\demo-state.js`（**必须与 exe 同目录的 `ui\` 文件夹**）
- `README.txt`
- `LICENSE.txt`（Apache-2.0 完整条款）

前置：Windows 10/11 x64 + Microsoft Edge WebView2 Runtime（Windows 11 通常自带）。启动时**必须传项目路径**；无参时回退到编译机上的
`examples/polyglot-demo` 路径，分发机器上通常不存在。

本版 Studio 能力：文件打开/编辑/保存（baseHash 409 冲突对话框、每文件 20 份备份、历史版本/恢复、查找替换）、结构画布与策略/计划哈希归档、
Prompt 任务、执行改写对话框与结果面板、**审计徽标与只读证据链 Inspector、run 选择器与真实 before/after 对比、模块级人工审阅（只记录）、
证据驱动草稿 / Auto Rewrite 面板（只读预览 → 显式保存 → 显式 apply → 显式批准运行）**；菜单/可调边栏/浮窗拖动、Tauri 桌面窗口控制。

## 本版其余内容（累积，沿自首个 preview 与 267-test 轮）

- **入口层**：`atlas audit`、`atlas badge`（确定性 SVG，`--out` / `--from-json` / stdin / UTF-16 BOM）、AI-PR Guardian 文档与 workflow 示例。
- **分析与门禁**：7 语言家族 adapter（TS/JS、Python、Java/Kotlin、C/C++、Go、Rust、C#）；TS `tsconfig/jsconfig` 别名；
  cycles / boundary / unresolved / largeFile / secret 等规则；`verification.strict` 与 required evidence coverage；
  外部命令 gates（`--run-commands`）、SARIF 导入（`--sarif`）；structure policy（forbid/allow/lock）；planHash/baseCommit 归档；导入置信度。
- **Auto Rewrite（`atlas rewrite`）**：agent-agnostic 闭环（Gate → Fix Prompt → Agent → 重验 → 重试），隔离副本 / `--in-place` 快照回滚，
  Trust Guard（policy/baseline/structure-policy、SCOPE、预算），`--sarif` 输入快照。
- **证据链 / 人审 / 草稿**：`atlas evidence`（只读投影，demo 25 nodes / 10 evidence / 1 gap / 5 unknowns）、B1/B2 审计画布、B3 before/after、B4 人审记录、
  C1/C2 `auto-prompt`、C4 `auto-rewrite`、C Studio UI（本轮）、Change Proof MVP（本轮）。
- **接入**：MCP stdio server（10 工具）、`atlas link` CLI（AGENTS/CLAUDE/.cursor managed block，`--check`/dry-run）、CI 模板。

## 测试 / 验证快照（2027-01-01 最终轮，本机实跑）

- `cargo build --release`（CLI）：exit 0，19.9s → `atlas.exe` 10,531,090 B（10:42:08 +08:00）；`--version` → `atlas 0.3.0`；
  `proof --help` / `proof verify --help` / `auto-prompt --help` / `auto-rewrite --help` / `evidence --help` exit 0。
- `cargo build --release --manifest-path desktop/Cargo.toml`：exit 0，54.9s → `autoatlas-desktop.exe` 36,563,661 B（10:42:41 +08:00）；
  唯一告警为 GNU ld 的 `.rsrc merge failure: multiple non-default manifests`（不阻断，沿用既有行为）。
- `cargo test`（源码 clean `636a704`）：**281 passed / 0 failed**（27 个 result 行，复跑 16.3s，exit 0）。
  如实记录：首次全量运行在 `tests/studio_evidence.rs::review_http_route_persists_but_never_changes_gate_verdict` 出现一次测试内
  HTTP 连接竞态（`connect studio: ConnectionRefused`，测试起 studio 子进程后连接）；`--test studio_evidence` 单独复跑 6/6 通过、
  全量复跑 281/281 通过，未改源码。
- **解包后复验**：zip 内 exe/dll/LICENSE/`ui/*` 的 SHA-256 与构建产物 / 源码 `LICENSE` / 源码 `studio/` 4 文件一致（`ui/app.js` 372,087 B、
  `ui/style.css` 158,023 B 为最新）；`README.txt` 已更新为 281 tests + C UI / proof 说明。
- **bundled `ui/` 独立目录实测**（解包 CLI/Studio zip 到 `%TEMP%\autoatlas-r4b-final-verify\{cli,studio}`，demo 复制到 `…\demo`，cwd 在 TEMP、未设 `AUTOATLAS_STUDIO_DIR`）：
  - CLI：`cli\atlas.exe studio …\demo --port 4337` → stdout **`assets: …\autoatlas-r4b-final-verify\cli\ui`**；`/api/health` 200；
    `GET /` 200（59,434 B，SHA = `ui/index.html`）；`/app.js` 200（372,087 B）、`/style.css` 200（158,023 B）、`/demo-state.js` 200（39,544 B）均与解包 `ui/` 一致。
  - `POST /api/auto/draft {"write":false}` → **200**（12,916 B），`written=false`、`draft.kind=autoatlas.auto_prompt_draft`、id `auto-ccb3ebcbc6da`、
    hash 64 hex、`blockedFindingCount=8`；demo 未生成 `.autoatlas/auto`，`prompts` 未变，`runs=0`（只读）。
    坏批准 `POST /api/auto/rewrite` → **400**，`runs` 仍为 0。测后已停进程、4337 释放。
  - Desktop：`studio\autoatlas-desktop.exe …\demo` → stdout **`assets: …\autoatlas-r4b-final-verify\studio\ui`**；`MainWindowTitle=AutoAtlas Studio`、Responding；
    CDP：`readyState=complete`、`document.title=polyglot-demo · AutoAtlas Studio`、`__TAURI__`、`is-desktop`、label `main`、1600×1000 @1.5 DPR、
    1 stylesheet + 2 scripts（`style.css`、`demo-state.js`、`app.js`）；**`#auto-section` 存在且 `data-auto-state=preview`、`data-auto-draft-id=auto-5f3ac64c5926`**（C UI 已加载并自动只读预览）；
    页面 `fetch('/app.js')`/`fetch('/style.css')`/`/api/health` 200、`POST /api/auto/draft` 200（`written=false`）；经 Tauri `close()` 后进程退出、端口释放。
- **`scripts/verify-release.ps1 -Release v0.3.0`**：`ALL OK: 2 download(s) match SHA256SUMS.txt (+ manifest)`，exit 0。
- **`scripts/test-install.ps1 -FromDirectory <dist>\releases\v0.3.0`**：**`ALL PASS: 90 checks passed`**（exit 0，12.2s；脚本始终以 `-NoPath` 调用安装器并断言
  User PATH 前后不变）；含：全新离线安装、zip 每个文件保留（含 `ui\`）、重复安装、`-SkipStudio`/`-SkipCli`、篡改 zip / SHA256SUMS 拒绝且不破坏既有安装、
  安装后验证失败回滚、**安装后的 bin\atlas.exe studio 起服并从自己的 `bin\ui` 提供资源**、无残留。

## 已知限制（请先读）

- **预览构建，未代码签名**：SmartScreen 可能拦截。**无 NSIS/MSI 安装器、无自动更新、无单实例**（一键安装脚本是 `scripts/install.ps1`，不是 MSI/NSIS）；
  桌面多开各自选端口/开窗。
- 桌面壳默认项目路径指向构建机；分发后**必须传项目路径**或设置 `AUTOATLAS_PROJECT_ROOT`。
- **解压/安装后必须保留 `ui\` 与可执行文件同目录**（CLI：`atlas.exe` 旁；Studio：`autoatlas-desktop.exe` 旁）；不要只拷贝单个 exe。`AUTOATLAS_STUDIO_DIR` 仍可覆盖资源目录。
- **Change Proof 是 self-integrity only**：`atlas proof verify` 不是密码学签名、不是来源/身份证明、不重新执行验证、也不证明记录的事实为真；proof 只是已记录事实的确定性投影。
- **C3 未实现**：没有外部 LLM 改写/润色 prompt；`auto-prompt` / `auto-rewrite` / `proof` 不调用模型或网络。`auto-rewrite` 需你自带本地 agent CLI（prompt 写 stdin）；
  **真实 Claude Code / Codex 未在本发布实测**（测试用 Node 假 agent）。**CI 不应调用 auto-rewrite**。
- 无强 sandbox；无 git/PR 自动化；无 token/成本预算；`--in-place` 仅快照恢复（强杀/断电无法回滚）。
- 人审（B4）只记录、不改变 verdict/findings；B3 快照仅摘要、不保存 patch 文本；旧 run 无 before/after 时显示 not recorded。
- 默认静态评估（`verification.strict: false`）；`strict: true` 时 required 命令未测 → UNKNOWN；coverage/mutation/完整语义未内建。
- **CI / AI-PR Guardian workflow 未在 GitHub 托管 runner 实测**；MCP 只在本地做原始 stdio 测试，未在真实 MCP 客户端实测。
- 本轮实际验证范围：解包后的 CLI `studio` 起服 + `/api/auto/draft` 只读 200 与解包桌面壳页面加载 / `#auto-section` 自动预览 / 退出；
  完整「保存→apply→批准→运行 fake agent」的交互 E2E 由源码仓库测试与前端 stub/E2E 记录支持，本轮 release 桌面未逐键点完整审批流。
  在线 raw URL 安装（经 GitHub）本轮未实跑（离线 `test-install.ps1` 90 checks 通过）；GitHub Release 附件需维护者上传后与本地哈希一致。
- **许可证：Apache License 2.0**；完整条款见仓库根 `LICENSE` 与各 zip 内 `LICENSE.txt`。第三方依赖保留各自许可证。
- 构建源码：`636a704481aa05ab6b2ed0d2f8a1e3689e3e4d66`（已 push、clean；仅有一个未跟踪的 `advice.md` 未纳入构建，与本项目源码无关）。
- 发布：<https://github.com/APImonO/AutoAtlas-releases/releases>（tag `v0.3.0-preview`）· 源码：<https://github.com/APImonO/AutoAtlas>。
