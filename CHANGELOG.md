# AutoAtlas Releases — CHANGELOG

## v0.3.0-preview — 2027-01-01 体验刷新：双语 Studio / --open / Lite / 可选自动更新（Windows x64，source f05b15c，281 tests）

用 clean 的源码 main `f05b15c0edeaf66b35ec081338da79b77c53e37f` 重建 CLI/desktop release 并重打两个 zip（资产名、dist 目录、tag 不变）；新增第 6 个附件 `RELEASE_NOTES.en.md`。取代 636a704 的 281-test 包。
详细说明与校验和见 [releases/v0.3.0/RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)、[RELEASE_NOTES.en.md](releases/v0.3.0/RELEASE_NOTES.en.md)。

### Added / 本轮新增

- **`atlas studio --open`**：服务监听后用默认浏览器打开 Studio URL（失败时打印 URL）；可配 `--port`；不带 `--open` 行为不变。
- **完整双语 Studio UI + 3 步向导**：新增 `ui/i18n.js`（98,382 B，`#lang-select` 中文/English；`window.AutoAtlasI18n`）；`index.html` 60,091 B / `style.css` 171,555 B / `app.js` 383,527 B 更新；`#auto-section` 加入 `1 Review draft → 2 Save & apply → 3 Approve & run` 向导（截图 35–38）。`ui/` 由 4 → **5 文件**（新增 i18n.js）。
- **Lite 安装（推荐；`install.ps1 -Lite`）**：只装 CLI zip（约 3.5 MB；浏览器 Studio，无需桌面壳/WebView2）；默认 full（CLI + 桌面壳）不变；full→Lite 重跑可切换并移除 `studio\`。
- **可选自动更新（默认关闭）**：`install.ps1 -AutoUpdate` 或 `scripts/update.ps1 -RegisterAutoUpdate` 登记当前用户每日计划任务（默认 09:00；任务名 `AutoAtlas Auto Update`；仅登录时运行）；`update.ps1` 数值版本比较、仅更高版本才调用现有 `install.ps1`（沿用 SHA256 校验/回滚）；`-CheckOnly` / `-UnregisterAutoUpdate`；成功写 `update-state.json`、失败写 `update.log`。无后台服务/托盘、无系统级安装、无签名更新根、无 delta；登记失败只 warning。
- **English edition 文档**：README.en.md、docs/en/{ARCHITECTURE,CHANGE_PROOF,GAP_LIST,INSTALL,RESULTS_SUMMARY,UPDATES,USAGE}.md；docs/UPDATES.md、docs/GAP_LIST.md；本发布新增 `RELEASE_NOTES.en.md`（第 6 个附件）。
- 安装/更新脚本：scripts/install.ps1、update.ps1、test-install.ps1、test-update.ps1（源码仓库 main；不在 zip 内）。
- 沿袭 281-test 线：C Studio UI（`/api/auto/*` + `#auto-section`）、Change Proof MVP（`atlas proof` / `proof verify`；self-integrity only，非签名）、证据链、B1–B4、auto-prompt / auto-rewrite、bundled `ui/`。

### Rebuilt / 新数值

- CLI zip **3,502,342 B** · `2a351490215becf31d2d949e32f162daae30ef31af712c18eea96fa600734f1d`；Studio zip **15,940,115 B** · `497e01a402e22292d0422f17a86047f6f1d11d82df13d5f36d04fdab926c41c9`。
- `atlas.exe` **10,532,002 B**（`a8db81737d3115948f736d5815783d6502d984649bb5a5f72442f9b3e0b50d93`，11:40:52）；`autoatlas-desktop.exe` **37,159,920 B**（`dc4b2a50d8393ba209daa679cd3ee64f76ab700349e2269537a01b2a30b25a90`，11:42:41）；dll 未变（160,880 B，`86545b66…3dda96d5`）。
- `ui/` 5 文件：index.html 60,091 B（`fd13f5f9…46ad56ec`）、style.css 171,555 B（`ae0ec5c5…bac21339`）、app.js 383,527 B（`86ff2ece…71ee2a49`）、demo-state.js 39,544 B（`18f90603…39e59c17`）、**i18n.js 98,382 B（`ec4c9ac3…241935a7`）**。
- `manifest.json` / `latest.json`：`source.commit=f05b15c…`、`publishedAt=2027-01-01T11:43:17+08:00`、新 bytes/sha、binaryBytes/binarySha256、includes/`ui[]`（5 文件）、notes 更新；新增 `notesEn` 字段。
- zip 内 `README.txt` 更新（281 tests、`--open`、Lite、双语、可选自动更新、5 文件 ui）；LICENSE 仍 Apache-2.0 全文。

### Verified

- 使用**隔离 `CARGO_TARGET_DIR`** 构建（默认 `target\release\atlas.exe` 被 4317/4318 服务占用，未杀、未覆盖）：`%TEMP%\atlas-r5-target-cli` CLI exit 0 64.1s；`%TEMP%\atlas-r5-target-desktop` desktop exit 0 172.5s（仅既有 ld manifest 告警）；构建后 4317/4318 仍为 PID 41092/43908，默认 exe mtime 仍 10:42:08。
- `cargo test`（clean f05b15c）→ **281 passed / 0 failed**（27 result 行，16.8s，exit 0）。
- 解包独立目录：CLI `assets: …\cli\ui`；`/`、`/app.js`、`/style.css`、`/demo-state.js`、`/i18n.js` 均 200 且 SHA 与包内一致；`POST /api/auto/draft {write:false}` → 200 written=false，无 `.autoatlas/auto`。desktop → `assets: …\studio\ui`，自选 4319（4317/4318 未动），CDP `readyState=complete`、`#lang-select`（zh/en）、`window.AutoAtlasI18n`、`setLang('en')` → `html lang=en-US` 且界面英文（三步向导文本出现）、`#auto-section` preview；Tauri close 后退出。
- verify-release.ps1 → ALL OK（exit 0）；test-install.ps1 → **ALL PASS: 218 checks passed**（34.6s）；test-update.ps1 → **total=133 passed=133 failed=0**（24.7s；任务已清理、真实 LOCALAPPDATA 未动）。

### Known limits

未签名 preview；无 NSIS/MSI 安装器、无单实例；自动更新默认关闭、opt-in 每日计划任务（仅登录时），无后台/托盘、无系统级、无签名根、无 delta（同源 SHA-256 非签名）；C3 未做；`proof verify` 仅 self-integrity；真实 agent/托管 CI/真实 MCP 客户端未测；`--open` 未实际触发自动开浏览器（只核对了 help 与源码行为）；本轮未实跑在线 raw 安装（离线 218 checks 通过）；release 桌面未逐键点完整审批流。解压/安装后必须保留 `ui\`（5 文件）与 exe 同目录。

## v0.3.0-preview — 2027-01-01 最终刷新（上一轮 636a704；已被 f05b15c 体验刷新取代，历史）：C Studio UI + Change Proof MVP（Windows x64，source 636a704，281 tests）

用已 push、clean 的源码 main `636a704481aa05ab6b2ed0d2f8a1e3689e3e4d66` 重建 CLI / desktop release 并重打两个 zip（资产名、dist 目录、tag 不变）。取代 01:49 的 267-test 包。
详细说明与校验和见 [releases/v0.3.0/RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)。

### Added / 本轮新增

- **C Studio UI（证据驱动草稿 / 批准式 auto rewrite，`/api/auto/*`）**：Inspector 证据节后新增 `#auto-section` — 证据加载并选中模块后自动只读预览 `POST /api/auto/draft {write:false}`（显示 id/hash/evidenceHash/blockers/scope/gaps/unknowns/完整 prompt；无 LLM）→ 显式「保存草稿」（`{write:true}`，只写 `.autoatlas/auto/prompts/`）→ 显式 apply（`POST /api/auto/apply {id,hash}`，需精确 hash）→ 显式勾选批准 + 填 agent 命令/上限 → `POST /api/auto/rewrite {approve:"<id>:<hash>",...}`。默认不写盘、不跑 agent；坏批准/非法上限 → 400 且不创建 run；始终隔离、有硬上限。
- **Change Proof MVP**：`atlas proof [PATH] [--run <ID>] [--json] [--out <FILE>]` 只读投影一次已记录 rewrite run 为确定性 `autoatlas.change_proof` v1（outcome/verdict、before-after 证据快照、改动文件、SCOPE、预算、命令、gaps、prompt 记录摘要）；`atlas proof verify <FILE> [--json]` 离线检查结构/内部一致性/proofHash（exit 0 合法、1 无效/篡改、2 不可读/用法错误）。**self-integrity only：不是密码学签名、不是来源/身份证明、不重新验证记录事实为真**；proof 不跑 agent/command、不重分析源码、不改 artifacts（唯一写入为显式 `--out`）。`tests/proof.rs` 13 项；`docs/CHANGE_PROOF.md`。
- **安装/使用文档与脚本**：`scripts/install.ps1`（一键，校验后安装；`-FromDirectory` 离线）、`scripts/test-install.ps1`（离线 90 checks）、`docs/INSTALL.md`、`docs/USAGE.md`、`docs/RESULTS_SUMMARY.md`、架构图。
- **测试 267 → 281（+14）**：`tests/proof.rs` 13、`tests/studio_evidence.rs` 5→6（/api/auto 路由）等；全量 **281 passed / 0 failed**（27 result 行）。
- **最新 Studio UI 资源**：`ui/app.js` **372,087 B**（`2b99642f…d4d33260`）、`ui/style.css` **158,023 B**（`a26fec2e…edc448cb`），`index.html`（59,434 B）/`demo-state.js`（39,544 B）未变；两 zip 的 `ui/` 与源码 `studio/` 逐字节一致。

### Rebuilt / 新数值（取代 267-test 包）

- CLI zip **3,461,188 B** · `2290f66800345b91adc39af3c442edf17cf9307a541a109125a1d6796c7d590c`；Studio zip **15,303,114 B** · `a99468393162acb2f5bef140acbc221cdbd3e3c61b1915f9c9674d0b74bf28b0`。
- `atlas.exe` **10,531,090 B**（`582cd0425eece5d11de51126e5b17b95be435efca9c772023030dfb968ce358a`，10:42:08）；`autoatlas-desktop.exe` **36,563,661 B**（`4a26d7a9d6430ceb501ddf129e70023ed5f8f079c3555bbc156b041786324b5d`，10:42:41）；`WebView2Loader.dll` 未变（160,880 B，`86545b66cdb0603bc26b626fb9ad610cb6e71f28d468f5ea66df23b03dda96d5`）。
- `manifest.json` / `latest.json`：`source.commit=636a704481aa05ab6b2ed0d2f8a1e3689e3e4d66`（已 push/clean）、`publishedAt=2027-01-01T10:43:47+08:00`、新 bytes/sha、binaryBytes/binarySha256、`includes`、`ui[]` 新哈希；移除旧的 `releaseHotfix` / “未提交 hotfix” 表述，notes 改为最终轮 281 tests / C UI / Change Proof。
- zip 内 `README.txt` 更新（281 tests、`proof` / C UI、bundled `ui/`）；`LICENSE.txt` 仍为 Apache-2.0 全文（`47b2b7375318c574ef44d0def1e28d296e8bac5940d24d2694f5d99e7053b780`）。

### Verified

- `cargo build --release` CLI exit 0 19.9s；desktop exit 0 54.9s（仅既有 ld manifest 告警）。`atlas --version` → atlas 0.3.0；`proof --help` / `proof verify --help` exit 0。
- `cargo test`：**281 passed / 0 failed**（27 result 行，复跑 16.3s，exit 0）。如实注记：首次全量运行在 `studio_evidence` 的 `review_http_route_...` 出现一次测试内 HTTP 连接竞态（ConnectionRefused），`--test studio_evidence` 单独复跑 6/6、全量复跑 281/281 通过；未改源码。
- 解包到 `%TEMP%\autoatlas-r4b-final-verify` 独立 cwd、demo 副本、未设 `AUTOATLAS_STUDIO_DIR`：CLI `atlas studio` → `assets: …\cli\ui`；`/` 200（= index.html SHA）、`/app.js` 200 372,087 B、`/style.css` 200 158,023 B、`/demo-state.js` 200；`POST /api/auto/draft {"write":false}` → 200、`written=false`、kind `autoatlas.auto_prompt_draft`、id `auto-ccb3ebcbc6da`、hash 64、blockedFindingCount 8；无 `.autoatlas/auto`、prompts 未变、runs=0；坏批准 → 400 且 runs 仍 0。desktop：`assets: …\studio\ui`；CDP `readyState=complete`、`__TAURI__`、`is-desktop`、label `main`、1600×1000 @1.5 DPR、`#auto-section` 存在且 `data-auto-state=preview`；页面 `POST /api/auto/draft` 200；Tauri close 后进程退出、端口释放。
- `scripts/verify-release.ps1 -Release v0.3.0` → ALL OK（exit 0）；`scripts/test-install.ps1 -FromDirectory <dist>\releases\v0.3.0` → **ALL PASS: 90 checks passed**（exit 0，12.2s；始终 `-NoPath`，User PATH 前后不变；含安装后的 `bin\atlas.exe studio` 从自有 `bin\ui` 起服）。

### Known limits

仍未签名；无 NSIS/MSI 安装器、无自动更新、无单实例；C3 外部 LLM 改写 prompt 未实现；`proof verify` 仅 self-integrity（非签名、非来源证明、不重验事实）；真实 Claude Code / Codex、托管 CI、真实 MCP 客户端未实测；在线 raw URL 安装未实跑（离线 90 checks 通过）。
release 桌面实测覆盖页面加载 / `#auto-section` 自动预览 / 只读 draft 200 / 退出，未逐键点完整「保存→apply→批准→fake agent」审批流。解压/安装后必须保留 `ui\` 与可执行文件同目录，不要只拷贝 exe。

## v0.3.0-preview — 2027-01-01 01:49 release-hotfix（267 tests，历史；已被 636a704 最终包取代）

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
