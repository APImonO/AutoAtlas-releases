# AutoAtlas v0.3.0-preview — Release Notes（2027-01-01 release-hotfix：Studio UI 资源已随包）

- **发布日期**：2027-01-01（Asia/Shanghai；当日两轮刷新构建，**当前为含 release-hotfix 的最终包**）
- **平台**：Windows x64
- **通道**：preview / 评估版（未代码签名）
- **来源**：源码仓库 <https://github.com/APImonO/AutoAtlas>，commit `995dc91685249a6d15d1dc7f1fcbe67700fbc7b3`（main）**+ release-hotfix**（工作树对 `src/studio.rs::find_studio_dir` 的修改；构建时未提交，由维护者随后提交为新 main）
- **Release tag**：`v0.3.0-preview`（与 GitHub Release 对齐；分发目录仍为 `releases/v0.3.0`，资产文件名不变）
- **前一快照**：commit `f364ecc`（226 tests，2026-12-31）。**本次刷新后的哈希以下表为准**；若 GitHub 附件仍是旧包，请以本仓库 `SHA256SUMS.txt` 为准，维护者会上传刷新后的附件。
- 当日 01:42 的第一轮刷新包（无 `ui/`）已被本 hotfix 包取代，其哈希不再列出。

## release-hotfix（2027-01-01 01:49 +08:00）：两个 zip 均内置 Studio UI 资源

**缺口**：当日 01:42 的刷新包只含可执行文件/README/LICENSE（Studio 另含 `WebView2Loader.dll`），**没有 Studio 网页静态资源**。
在没有源码的机器上，`atlas studio .` / 桌面壳找不到 `studio/index.html`，网页界面不可用。

**修复**：

1. `src/studio.rs::find_studio_dir`：优先查找 **exe 同目录 `ui\`**，其次 exe 同目录 `studio\`、父目录 `ui` / `studio\ui`，再退回源码
   `CARGO_MANIFEST_DIR/studio` 与 cwd `studio\`；`AUTOATLAS_STUDIO_DIR` 仍为最高优先级覆盖。
   用含该修改的源码重新 `cargo build --release`（CLI）与 `cargo build --release --manifest-path desktop/Cargo.toml`（desktop）。
2. 两个 zip 根目录新增 **`ui/`**，仅含 4 个静态文件，与源码 `studio/` 逐字节一致（不含 README/screenshots）：
   - `ui/index.html` 59,434 B · `7fd4a060324ab44e67a3e790ba772abc310c2e3d58e81aae4d9df90795696402`
   - `ui/style.css` 144,289 B · `b2d306ad641bf4377769e315415699d0605b8aa2b7b12a7633cd42ff6e77fd73`
   - `ui/app.js` 336,155 B · `2a2aff710da7cbbf4bcda9c9392a5446e05cb97361c84cae187fbe0a906cdd54`
   - `ui/demo-state.js` 39,544 B · `18f906032a1dd7f1ab4611a53e4b321458490ef676034715ef11460a39e59c17`
   - CLI zip：解压后是 `atlas.exe` 同目录的 `ui\`（一键安装脚本装到 `bin\` 后即 `bin\ui\`）；Studio zip：`autoatlas-desktop.exe` 同目录的 `ui\`（装到 `studio\` 后即 `studio\ui\`）。
   - zip 条目名使用标准正斜杠（`ui/index.html` 等），Windows 解压后为 `ui\index.html`。
3. 两个 zip 内的 `README.txt` 已说明 bundled `ui/` 的目录要求与 `atlas.exe studio <项目路径>` 用法。

**独立目录实测**（解包 CLI/Studio zip 到 `%TEMP%\autoatlas-r4b-hotfix-verify\cli` 与 `…\studio`，demo 复制到 `…\demo`，cwd=`…\autoatlas-r4b-hotfix-verify`（非源码目录），**未设 `AUTOATLAS_STUDIO_DIR`**）：

- CLI：`cli\atlas.exe studio …\demo --port 4337` 启动日志 `assets: C:\Users\ASUS\AppData\Local\Temp\autoatlas-r4b-hotfix-verify\cli\ui`；
  `GET /api/health` → 200；`/`、`/app.js`、`/style.css`、`/demo-state.js` 均 **200**，响应体字节数/SHA-256 与包内 `ui/` 文件完全一致（Content-Type: text/html / text/javascript / text/css）。
  测试后已结束进程，4337 释放。
- Desktop：`studio\autoatlas-desktop.exe …\demo` 启动日志 `assets: …\autoatlas-r4b-hotfix-verify\studio\ui`；
  `MainWindowTitle=AutoAtlas Studio`、Responding；WebView2 CDP：`readyState=complete`、`document.title=polyglot-demo · AutoAtlas Studio`、
  `window.__TAURI__` 存在、`is-desktop`、label `main`、1600×1000 @1.5 DPR、样式表 1 / 脚本 2（`style.css`、`demo-state.js`、`app.js` 均加载）、
  页面 `fetch('/app.js')` 200 / `fetch('/style.css')` 200 / `/api/health` 200；经 Tauri `close()` 后进程退出，端口/9230 释放。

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

## 下载与哈希（hotfix 后最终包）

| 文件 | 字节 | SHA-256 |
|---|---:|---|
| `AutoAtlas-CLI-v0.3.0-windows-x64.zip` | **3,260,659** | `fe169f9541265b81d87c773b2dece46380f4f3bc47b92e867d01d1d86e518da0` |
| `AutoAtlas-Studio-v0.3.0-windows-x64.zip` | **14,592,764** | `8b521b895275a62a7583f97caa6e3a2d0d9dcf8a8e6e638eb9c6e9dc74d74fbf` |

解包后二进制（也记录在 `manifest.json`）：

- CLI `atlas.exe`：**9,824,606 bytes** · SHA-256 `3b9d0c31e454457398eef5e1e89559af095d3b952640f193a4ff7f05df59be32` · `--version` → `atlas 0.3.0`
- Studio `autoatlas-desktop.exe`：**35,414,734 bytes** · SHA-256 `f61663f6ab521a9eefeffafe9ac4a0d43b2658efb04ba49b5f18e2aeb402d50d`
- Studio 附带 `WebView2Loader.dll`：160,880 bytes · SHA-256 `86545b66cdb0603bc26b626fb9ad610cb6e71f28d468f5ea66df23b03dda96d5`（未变）
- `ui/` 4 文件：见上「release-hotfix」；`manifest.json` 的两个 artifact 下均有 `ui[]`（file/bytes/sha256），`includes` 也列出。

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
> 支持 `-FromDirectory .\releases\v0.3.0` 离线安装与 `-InstallDir <dir> -NoPath` 自定义目录。脚本把 zip 根全部内容（含 `ui/`）解压到
> `bin\`（CLI）与 `studio\`（Studio），因此装后为 `bin\atlas.exe` + `bin\ui\`、`studio\autoatlas-desktop.exe` + `studio\ui\`。

**方式 B：手动使用 zip（本发布实际校验过的路径）**

```powershell
Expand-Archive .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-CLI -Force
.\AutoAtlas-CLI\atlas.exe --version            # atlas 0.3.0
.\AutoAtlas-CLI\atlas.exe audit .
.\AutoAtlas-CLI\atlas.exe studio D:\path\to\your\project   # 浏览器 Studio UI；需同目录 ui\

Expand-Archive .\releases\v0.3.0\AutoAtlas-Studio-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-Studio -Force
.\AutoAtlas-Studio\autoatlas-desktop.exe D:\path\to\your\project   # 必须传项目路径（或设 AUTOATLAS_PROJECT_ROOT）
```

解压整个 zip 到一个目录即可得到正确布局（exe 与 `ui\` 同级）；**不要单独只拷贝 exe**。

## CLI 包内容（zip 根）

- `atlas.exe`：AutoAtlas CLI v0.3.0（本快照 267 tests + hotfix）
- `ui\index.html`、`ui\style.css`、`ui\app.js`、`ui\demo-state.js`：浏览器版 Studio 的静态资源（bundled）
- `README.txt`：解包后最短使用说明（含 bundled ui、`evidence` / `auto-prompt` / `auto-rewrite` 新命令与限制）
- `LICENSE.txt`：Apache License 2.0 完整条款

本包**不包含 demo 仓库 / 源码**。快速验证（解包后实跑，exit 0）：

```powershell
.\atlas.exe --version                       # atlas 0.3.0
.\atlas.exe auto-prompt --help              # exit 0
.\atlas.exe auto-rewrite --help             # exit 0，含 --approve 说明
.\atlas.exe evidence --help                 # exit 0
.\atlas.exe evidence . --json               # 只读证据链；成功即 0
.\atlas.exe auto-prompt .                   # 只读预览：只打印草稿，不写任何文件
.\atlas.exe studio . --port 4337            # 打印 assets: <exe dir>\ui，浏览器打开 http://127.0.0.1:4337/
```

主要命令：`audit`、`badge`、`analyze`、`assess`、`gate`、`evidence`、`auto-prompt`、`auto-rewrite`、`prompt`、`fix-prompt`、
`rewrite`、`link`、`studio`、`mcp`、`baseline`。`audit` / `gate` 退出码：`0` 通过（含 advisory）、`1` BLOCKED 或 UNKNOWN、`2` 用法/执行错误。

## Studio 包内容（zip 根）

- `autoatlas-desktop.exe`（Tauri 2 桌面壳，内嵌 Studio server；无边框窗口）
- `WebView2Loader.dll`（**必须与 exe 同目录**）
- `ui\index.html`、`ui\style.css`、`ui\app.js`、`ui\demo-state.js`（**必须与 exe 同目录的 `ui\` 文件夹**；bundled）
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

- `cargo test`（源码 = HEAD `995dc91` + 未提交的 `src/studio.rs` hotfix）：**267 passed / 0 failed**（exit 0，50.0s；hotfix 前同一测试集首次实跑 17.1s）。
- `cargo build --release`（CLI，含 hotfix）：exit 0，21.2s → `atlas.exe` 9,824,606 B（01:48:10 +08:00）；`--version` → `atlas 0.3.0`。
- `cargo build --release --manifest-path desktop/Cargo.toml`（含 hotfix）：exit 0，47.2s → `autoatlas-desktop.exe` 35,414,734 B（01:48:29 +08:00）；
  唯一告警为 GNU ld 的 `.rsrc merge failure: multiple non-default manifests`（不阻断，沿用既有行为）。
- **解包后复验**：CLI zip 含 `atlas.exe / LICENSE.txt / README.txt / ui/{index.html,style.css,app.js,demo-state.js}`；Studio zip 含
  `autoatlas-desktop.exe / WebView2Loader.dll / LICENSE.txt / README.txt / ui/{同 4 文件}`。zip 内所有 exe/dll/LICENSE/ui 的 SHA-256
  与构建产物 / 源码 `LICENSE` / 源码 `studio/` 4 文件一致；解包后的 `atlas.exe --version`、`auto-prompt --help`、`auto-rewrite --help`、`evidence --help` 均 exit 0。
- **只读功能实跑**（解包后的 atlas.exe 对 `examples/polyglot-demo`）：`evidence --json` exit 0 → 25 nodes / 10 evidence / 1 gap / 5 unknowns；
  `auto-prompt` exit 0 打印草稿并声明 “No files were written”（未产生 `.autoatlas/auto/`，源码工作树无变化）；
  `auto-rewrite` 不带 `--approve` → exit 2（clap 用法错误，未启动任何 agent）。
- **bundled `ui/` 独立目录实跑**：见上「release-hotfix → 独立目录实测」：CLI `atlas studio` 与解包后的 desktop 均打印
  `assets: …\cli\ui` / `assets: …\studio\ui`；HTTP `/`、`/app.js`、`/style.css`、`/demo-state.js` 200 且 SHA 匹配；desktop 页面
  `readyState=complete`、`__TAURI__`、`is-desktop`、label `main`、1600×1000 @1.5 DPR、Tauri `close()` 后退出、端口释放。
  cwd 为 TEMP 独立目录、demo 为 TEMP 副本、`AUTOATLAS_STUDIO_DIR` 未设置。
- **`scripts/verify-release.ps1 -Release v0.3.0`**：`ALL OK: 2 download(s) match SHA256SUMS.txt (+ manifest)`，exit 0。
- **一键安装脚本离线实跑**（`scripts/install.ps1`）：`-FromDirectory releases\v0.3.0 -InstallDir <临时目录> -NoPath` → exit 0；
  先校验两个 zip 的 SHA-256 再安装；安装后 `atlas --version` → `atlas 0.3.0`；安装目录含 `bin\ui\` 与 `studio\ui\`。
  未测试在线 raw URL 下载与修改用户 PATH 的路径（`-NoPath` 跳过）。

## 已知限制（请先读）

- **预览构建，未代码签名**：SmartScreen 可能拦截。**无安装器（NSIS/MSI）、无自动更新、无单实例**；桌面多开各自选端口/开窗。
- 桌面壳默认项目路径指向构建机；分发后**必须传项目路径**或设置 `AUTOATLAS_PROJECT_ROOT`。
- **解压/安装后必须保留 `ui\` 与可执行文件同目录**（CLI 为 `atlas.exe` 同目录；桌面为 `autoatlas-desktop.exe` 同目录）；
  不要只拷贝单个 exe。`AUTOATLAS_STUDIO_DIR` 仍可覆盖资源目录。
- **C3 未实现**：没有外部 LLM 改写/润色 prompt，`auto-prompt` / `auto-rewrite` 不调用模型/网络。`auto-rewrite` 需你自带本地 agent CLI
  （prompt 写 stdin）；**真实 Claude Code / Codex 未在本发布实测**，仅测试用 Node 假 agent。**CI 不应调用 auto-rewrite**。
- 无强 sandbox；无 git/PR 自动化；无 token/成本预算；`--in-place` 仅快照恢复（强杀/断电无法回滚）。
- 人审（B4）只记录，不改变 verdict/findings；B3 快照仅摘要、不保存 patch 文本；旧 run 无 before/after 时显示 not recorded。
- 默认静态评估（`verification.strict: false`）；`strict: true` 时 required 命令未测 → UNKNOWN。coverage/mutation/完整语义未内建。
- **CI / AI-PR Guardian workflow 未在 GitHub 托管 runner 实测**（`gh` token 缺 `workflow` scope，workflow 文件未推送）；MCP 只在本地做原始 stdio 测试，
  未在真实 MCP 客户端实测。一键 `scripts/install.ps1` 在打包后（01:43）同步出现于源码工作树，待提交/推送（见「安装」）；其离线本地安装路径已实跑通过，
  在线 raw URL / 修改用户 PATH 路径未测。**桌面 UI 的 `goto` 外部网址、拖拽等交互不在本轮 hotfix 验证范围**（只验证窗口/页面加载/资源 200/退出）。
- **许可证：Apache License 2.0**；完整条款见仓库根 `LICENSE` 与各 zip 内 `LICENSE.txt`。第三方依赖保留各自许可证。
- **源码工作树说明**：本次构建时 HEAD 为 `995dc91`，但工作树含未提交的 `src/studio.rs` hotfix（已编入二进制）以及他人的文档修改
  （README、docs/*、`docs/assets/`、`scripts/install.ps1` 等，未编入二进制）。`manifest.json` 的 `source.commit` 仍记为 `995dc91…`，
  `source.note` 注明「+ release-hotfix: Studio UI assets bundled」；lead 提交后可将 commit 更新为新 main。
- 发布：<https://github.com/APImonO/AutoAtlas-releases/releases>（tag `v0.3.0-preview`）· 源码：<https://github.com/APImonO/AutoAtlas>。
