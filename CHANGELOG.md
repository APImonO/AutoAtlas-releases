# AutoAtlas Releases — CHANGELOG

## v0.3.0-preview — 2027-01-01 release-hotfix：Studio UI 资源随包（Windows x64，source 995dc91 + hotfix，267 tests）

修复当日 01:42 第一轮刷新包缺少 Studio 网页静态资源的缺口（无源码机器上 `atlas studio` / 桌面壳找不到 `studio/index.html`）。本 hotfix 包取代 01:42 包；资产名、dist 目录、tag 均不变。
详细说明与校验和见 [releases/v0.3.0/RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)。

### Fixed / hotfix

- `src/studio.rs::find_studio_dir`：优先查 exe 同目录 `ui\`，其次 exe 同目录 `studio\`、父目录 `ui` / `studio\ui`，再退回源码 `CARGO_MANIFEST_DIR/studio` 与 cwd `studio\`；`AUTOATLAS_STUDIO_DIR` 仍最高优先。用含 hotfix 源码重编 CLI 与 desktop release。
- 两个 zip 根均新增 `ui/`（正斜杠标准 ZIP 条目），仅 4 个静态文件、与源码 `studio/` 逐字节一致（不含 README/screenshots）：`ui/index.html`（59,434 B）、`ui/style.css`（144,289 B）、`ui/app.js`（336,155 B）、`ui/demo-state.js`（39,544 B）。
- zip 内 `README.txt` 更新：说明 bundled `ui/` 的目录要求与 `atlas.exe studio <项目路径>` 用法。
- `manifest.json` / `latest.json`：新 bytes/sha、binaryBytes/binarySha256；`includes` 加入 `ui/*`，新增 `ui[]`（file/bytes/sha256）与 `releaseHotfix` 字段；`publishedAt=2027-01-01T01:49:13+08:00`；`source.commit` 保持 `995dc91…`，`source.note` / `build.hotfix` 注明 “release-hotfix: Studio UI assets bundled”（`studio.rs` 修改构建时未提交，lead 随后提交为新 main）。

### Rebuilt / 新数值（取代 01:42）

- CLI zip **3,260,659 B** · `fe169f9541265b81d87c773b2dece46380f4f3bc47b92e867d01d1d86e518da0`；Studio zip **14,592,764 B** · `8b521b895275a62a7583f97caa6e3a2d0d9dcf8a8e6e638eb9c6e9dc74d74fbf`。
- `atlas.exe` **9,824,606 B**（`3b9d0c31e454457398eef5e1e89559af095d3b952640f193a4ff7f05df59be32`）；`autoatlas-desktop.exe` **35,414,734 B**（`f61663f6ab521a9eefeffafe9ac4a0d43b2658efb04ba49b5f18e2aeb402d50d`）；`WebView2Loader.dll` 不变（160,880 B，`86545b66cdb0603bc26b626fb9ad610cb6e71f28d468f5ea66df23b03dda96d5`）。
- `ui/` 4 文件（两 zip 相同）：`index.html` 59,434 B / `7fd4a060324ab44e67a3e790ba772abc310c2e3d58e81aae4d9df90795696402`；`style.css` 144,289 B / `b2d306ad641bf4377769e315415699d0605b8aa2b7b12a7633cd42ff6e77fd73`；`app.js` 336,155 B / `2a2aff710da7cbbf4bcda9c9392a5446e05cb97361c84cae187fbe0a906cdd54`；`demo-state.js` 39,544 B / `18f906032a1dd7f1ab4611a53e4b321458490ef676034715ef11460a39e59c17`。

### Verified

- `cargo test`（含 hotfix 源码）→ **267 passed / 0 failed**（exit 0，50.0s）；CLI build exit 0 21.2s；desktop build exit 0 47.2s（仅既有 ld manifest 告警）。
- 解包到 `%TEMP%` 独立目录、demo 用副本、cwd 不在源码、未设 `AUTOATLAS_STUDIO_DIR`：`atlas.exe studio … --port 4337` 日志 `assets: …\cli\ui`；`/`、`/app.js`、`/style.css`、`/demo-state.js` 均 200 且 SHA 与包内一致；desktop 日志 `assets: …\studio\ui`，CDP `readyState=complete`、`__TAURI__`、`is-desktop`、label `main`、1600×1000 @1.5 DPR、样式/脚本加载正常，`fetch('/app.js')`/`fetch('/style.css')` 200，Tauri `close()` 后进程退出、端口释放。
- `verify-release.ps1 -Release v0.3.0` → ALL OK（exit 0）；`scripts/install.ps1 -FromDirectory … -InstallDir <temp> -NoPath` 离线实跑 exit 0（装后 `bin\ui\`、`studio\ui\` 均在；`atlas --version` → atlas 0.3.0）。

### Known limits（仍未做 / 未实测）

仍未签名；无安装器（NSIS/MSI）、无自动更新、无单实例；C3 外部 LLM 改写 prompt 未实现；真实 Claude Code / Codex、托管 CI、真实 MCP 客户端未实测；在线 raw URL 安装与修改用户 PATH 未测。**解压/安装后必须保留 `ui\` 与可执行文件同目录，不要只拷贝 exe**；`AUTOATLAS_STUDIO_DIR` 仍可覆盖资源目录。

## v0.3.0-preview — 2027-01-01 第一轮刷新（01:42，已被 01:49 hotfix 取代；Windows x64，source 995dc91，267 tests）

用当前源码 main（`995dc91685249a6d15d1dc7f1fcbe67700fbc7b3`）重建 CLI 与 Studio 桌面包并重新发布。资产名不变；GitHub release tag 仍 `v0.3.0-preview`，dist 目录仍 `releases/v0.3.0`。
（以下是 01:42 第一轮刷新的记录，其字节/哈希已被 01:49 hotfix 取代，仅保留历史。）
详细说明与校验和见 [releases/v0.3.0/RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)。

### Added / 本次新增

- **证据链（A3）**：`atlas evidence [PATH] [--json] [--out <file>] [--run <id>]` 只读投影 `autoatlas.evidence` v1（root → module → finding → 证据事件；evidence[]/gaps[]/unknowns[]）。不跑 commands、不重分析源码、不改 verdict；成功 exit 0，坏/缺输入 exit 2。`--run` 支持 attempt 节点与相邻 attempt 序列；有真实 before/after 快照时为 `attempt_before_after`，旧 run 不伪造 diff。demo 只读实跑：25 nodes / 10 evidence / 1 gap / 5 unknowns。
- **Studio 审计画布 / 证据链（B1/B2）**：模块审计徽标（blocked/advisory/pass/unknown/not_run + finding 数）；只读 Inspector 可折叠 模块 → finding → 证据事件，含 gaps、空态/错误重试与「未记录」提示。
- **run 选择器 + 真实 before/after（B3）**：`GET /api/runs` 选择当前审计或 rewrite run；新 run 在 `attempts[].before/after` 记录真实 EvidenceSnapshot（verdict / blocking / advisory / findings 摘要 / changedFiles / verificationComplete），界面展示真实对比；旧 run 标 not recorded，不补造 diff。
- **人工审阅（B4）**：`POST /api/review` + `.autoatlas/reviews.json`；模块级四态 approved / rejected / needs_work / unreviewed + note；evidence 节点合并 review；**只记录、不改 verdict/findings**；坏 reviews.json → `reviews_unreadable` gap。
- **证据驱动提示词 `atlas auto-prompt`（C1/C2）**：确定性草稿；默认只读；`--write` 只写 `.autoatlas/auto/prompts/<ID>.md|json`；`--apply <ID> --expect-hash <HASH> --yes` 校验草稿 hash + evidence hash 后复制为 active prompt。
- **审批式 `atlas auto-rewrite --approve <ID>:<HASH>`（C4）**：批准值须同时匹配当前草稿 hash 与已 apply 的 active prompt hash，且证据未过期；否则 exit 2 且不启动 agent。始终隔离（无 in-place / 禁止 out-of-scope）、attempts / 总时长 / 改动文件上限，`--run-commands` 仅显式 opt-in；本地人工工具，CI 不应调用。
- **测试**：`cargo test` **267 passed / 0 failed**（本机 17.1s 实跑；较上一快照 +41：evidence 14、auto_prompt 11、review 3 等）。

### Changed / 重新构建

- `atlas.exe` **9,823,582 B**（`c7a8bc9cbaaf614341d2ebc0e492a2bf9b541dd58046d07c80cd37f731b3c1d1`）← 8,851,011 B；`autoatlas-desktop.exe` **35,414,086 B**（`84bd2bb5f8aabbb11a973c9e1ed5f4506319970cf9b34d313301787296b6e1ed`）← 33,730,191 B；`WebView2Loader.dll` 不变（160,880 B，`86545b66cdb0603bc26b626fb9ad610cb6e71f28d468f5ea66df23b03dda96d5`）。
- CLI zip **3,128,476 B** · `fb5a0d20a482d762cd5ce463b562a528cabdef2711ac13d225e3d1a8c7af0ef9`；Studio zip **14,460,043 B** · `bac8d499ec43a17f10767e087a1331fafb89709bb49042eee6fb4d98de4e4dc2`（旧：2,854,614 B / `e9842419…ac200217`；13,404,780 B / `11c758f8…e4451cfd`）。
- `manifest.json` / `latest.json`：`source.commit=995dc91685249a6d15d1dc7f1fcbe67700fbc7b3`；`tag` 统一为 `v0.3.0-preview`（旧 manifest 写的是 `v0.3.0`，现与 GitHub Release 对齐）；`publishedAt=2027-01-01T01:42:42+08:00`；binaries bytes/sha、includes/requires、notes 更新。
- zip 内 `README.txt` 更新（新命令与限制）；`LICENSE.txt` 仍为 Apache-2.0 全文（`47b2b7375318c574ef44d0def1e28d296e8bac5940d24d2694f5d99e7053b780`，与源码 `LICENSE` 一致）。

### Known limits（仍未做 / 未实测）

C3 外部 LLM 改写 prompt 未实现（auto-* 不调用任何 LLM / 网络模型）；仍未签名、无安装器（NSIS/MSI）、无自动更新、无单实例；真实 Claude Code / Codex 未实测（Node 假 agent）；CI 托管 runner / 真实 MCP 客户端未实测；一键 `scripts/install.ps1` 在打包后（01:43）同步出现于源码工作树，尚待提交/推送。

## v0.3.0-preview — 2026-12-31 首个快照（Windows x64，source f364ecc，226 tests）

首个分发的预览构建（CLI + Studio 桌面）。详细说明与校验和见 [releases/v0.3.0/RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)。
（以下为上一快照记录，其字节/哈希已被 2027-01-01 刷新取代。）

### Added / 已包含

- **入口层（plan.md Phase 0）**：`atlas audit`（一次输出 verdict/blocking/advisory/cycles/boundary/unresolved/languages；exit 0/1/2 同 gate）、`atlas badge`（确定性 shields 风格 SVG；`--out`/`--from-json`/stdin/UTF-16 BOM）、AI-PR Guardian 文档与 workflow 示例、README 5 分钟首屏。
- **分析 / 门禁**：7 语言 adapter（TS/JS、Python、Java/Kotlin、C/C++、Go、Rust、C#）；TS `tsconfig/jsconfig` `baseUrl` + 单 `*` `paths` 别名；cycles/boundary/unresolved/largeFile/secret 规则；`verification.strict` + required evidence coverage；`--run-commands`、`--sarif` 导入；structure policy（forbid/allow/lock）。
- **Auto Rewrite**：`atlas rewrite` agent-agnostic 闭环（Gate → Fix Prompt → Agent → 重验 → 反馈重试），隔离副本 / `--in-place` 快照回滚，Trust Guard（policy/baseline/structure-policy 防篡改、SCOPE 强制、总时长/改动文件预算），`--sarif` 输入快照。
- **Atlas Studio 桌面**（Tauri 2，bundled debug→release）：文件打开/编辑/保存（hash + baseHash 409 冲突对话框、每文件 20 份备份、历史版本/恢复、当前文件查找/替换）、结构画布与策略/计划哈希归档、Prompt 任务、执行改写对话框、工作流菜单/边栏/小浮窗拖动。
- **接入**：MCP stdio server（10 个工具，含结构编译/策略/计划/运行记录；部分参数 opt-in）、`atlas link` CLI（AGENTS/CLAUDE/.cursor managed block，`--check`/dry-run）、CI/Action/Guardian 模板。

### Changed / 注意

- 这是**预览**：版本号 0.3.0 沿用源码 crate 版本；源码仓库 <https://github.com/APImonO/AutoAtlas>，commit `f364ecc547a03462fedc46c9c9ef7f70a3dcc9c5`（tag `v0.3.0-preview`）。以该 commit + 产物 SHA-256 为准。
- 默认仍为静态评估（`verification.strict: false`）；要收紧须显式配置 `verification.strict: true` 并运行 `--run-commands`。
- 未签名；无安装包/自动更新/单实例；桌面默认项目根是构建机路径 → 分发后必须传项目目录参数。

### Known limits（未验证项）

真实 LLM/agent 未实测（仅 Node 假 agent 测试）；无强沙箱；无 git/PR 自动化；CI/Guardian workflow 未在 GitHub 托管 runner 实测；MCP 未在真实客户端实测；coverage/mutation/完整语义未内建。

### License

**Apache-2.0**（Apache License, Version 2.0）；见仓库根 `LICENSE`，zip 包内附 `LICENSE.txt`。源码：<https://github.com/APImonO/AutoAtlas>。
