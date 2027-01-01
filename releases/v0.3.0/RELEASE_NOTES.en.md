# AutoAtlas v0.3.0-preview — Release Notes (2027-01-01 experience refresh: bilingual Studio / `--open` / Lite install / opt-in auto-update)

- **Release date**: 2027-01-01 (Asia/Shanghai; new refresh on the same day). Supersedes the 636a704 281-test package.
- **Platform**: Windows x64
- **Channel**: preview / evaluation build (not code-signed)
- **Source**: <https://github.com/APImonO/AutoAtlas>, commit `f05b15c0edeaf66b35ec081338da79b77c53e37f` (main, 2027-01-01; pushed, clean working tree)
- **Release tag**: `v0.3.0-preview` (aligned with the GitHub Release; the dist directory is still `releases/v0.3.0` and asset file names are unchanged)
- **Earlier snapshots**: `636a704` (281 tests, 2027-01-01 10:43), `995dc91` (267 tests), `f364ecc` (226 tests). **The hashes below are authoritative for this package.**
- **中文版**: [RELEASE_NOTES.md](RELEASE_NOTES.md)

## New in this refresh (since the 636a704 final round)

### 1) `atlas studio --open` (new CLI flag for the browser Studio)

- `atlas studio <PATH> --open` opens the Studio URL in the **default browser** once the server is listening (Windows default browser; if opening fails it prints the URL so you can open it manually).
- Works with `--port`: `atlas studio . --open --port 4320`. Without `--open`, behaviour is unchanged (start the server and print the URL).
- Verification this round: `atlas studio --help` includes `--open`. **The automatic browser launch itself was not triggered** (to avoid opening a browser window); the server and assets were verified without `--open`.

### 2) Full bilingual Studio UI + 3-step guide

- New `ui/i18n.js` (**98,382 B**); `index.html` / `style.css` / `app.js` updated: the title bar now has a language selector **`#lang-select`** (`中文` / `English`, values `zh` / `en`).
- Switching to English translates the whole UI (menus, evidence chain, C panel, guide, ...); switching back gives Chinese. CDP check: `window.AutoAtlasI18n` exists; after `setLang('en')` the page has `html lang=en-US` and the UI text is English (`Structural Blueprint Workbench`, `Evidence-driven draft / Auto Rewrite`, ...); switching back to `zh` restores Chinese.
- The evidence-driven draft / Auto Rewrite panel (`#auto-section`) now shows a **3-step guide**:
  `1 Review draft → 2 Save & apply → 3 Approve & run` (with state / read-only notices / approval form in the same panel).
  Screenshots: `35-auto-guide.png`, `36-auto-guide-run.png`, English UI `37-english-evidence.png`, `38-english-auto.png`.
- **`ui/` now has 5 files**: `index.html`, `style.css`, `app.js`, `demo-state.js`, `i18n.js` (both zips include them; byte-identical to source `studio/`).

### 3) Lite install (recommended; `install.ps1 -Lite`) and the default full install

- **Lite**: installs the CLI zip only (about **3.5 MB** download; `atlas.exe` + `ui\` web assets + browser Studio), **no desktop shell and no WebView2 required**; open the browser Studio with `atlas studio . --open`. Result: `bin\atlas.exe` + `bin\ui\`, `install.json.installMode="lite"`, no `studio\`.
- **Full (default, without `-Lite`)**: CLI + Studio desktop shell (CLI zip + Studio zip, about 19 MB; requires the WebView2 Runtime).
- Re-running the installer with `-Lite` on an existing full install keeps the CLI + `bin\ui\`, then removes the old `studio\` desktop component after verification and rewrites `install.json` to `"lite"`. `-Lite` and `-SkipCli` are mutually exclusive.
- Source-repo scripts (**not inside the zips**): `scripts/install.ps1` with `-Lite`, `-Tag`, `-InstallDir`, `-NoPath`, `-FromDirectory` (offline, still enforces SHA-256), `-SkipCli` / `-SkipStudio`, `-AutoUpdate`, ...
- The installer downloads `SHA256SUMS.txt` and verifies the zips first; on mismatch it does **not extract and does not touch an existing installation**.

### 4) Opt-in auto-update (OFF by default; `-AutoUpdate` / `scripts/update.ps1`)

- **Default OFF**: the installer registers no scheduled task unless you explicitly pass `install.ps1 -AutoUpdate` (after a successful install) or run `scripts/update.ps1 -RegisterAutoUpdate`. It then registers a **per-user daily scheduled task** (default **09:00**, task name `AutoAtlas Auto Update`; `-TaskName` / `-TaskTime` configurable; runs only while the user is logged on).
- `scripts/update.ps1`: reads `install.json` + the release feed → numeric version comparison (only a higher version updates; no downgrade) → invokes the **existing `install.ps1`** as a child process (reusing its SHA-256 check / staging / rollback / version check; not a second installer); writes `update-state.json` on success, and `update.log` on real failures without writing a success state. Manual modes: `-CheckOnly`, `-UnregisterAutoUpdate`. Scope: full zip updates (Lite downloads only the CLI zip; Full downloads CLI + Studio zips).
- Tested: `scripts/test-install.ps1` **218 checks** (includes `-Lite`, `-AutoUpdate`, warning-only failed registration, task cleanup, User PATH unchanged); `scripts/test-update.ps1` **133 checks** (real scheduled-task register/query/unregister, bad feeds / tampered zip fail closed, synthetic 9.9.9 upgrade, real LOCALAPPDATA untouched).
- **Limits**: not a background service or tray agent, not a machine-wide/admin install, no signed update root, no delta/incremental patches, no staged rollout / rollback / side-by-side versions; `update.ps1` is Windows x64 preview only; update integrity is same-origin SHA-256 checking, **not a signature**; failed registration only warns (install still exits 0 and is not rolled back).

### 5) English edition / documentation

- English docs: `README.en.md`, `docs/en/{ARCHITECTURE,CHANGE_PROOF,GAP_LIST,INSTALL,RESULTS_SUMMARY,UPDATES,USAGE}.md`.
- Chinese docs: `docs/UPDATES.md` (auto-update), `docs/INSTALL.md` (Lite/Full, upgrade/uninstall, troubleshooting), `docs/USAGE.md`, `docs/GAP_LIST.md`, `docs/RESULTS_SUMMARY.md`.
- New English release notes: this file, **`RELEASE_NOTES.en.md`** (the 6th GitHub Release attachment).

## Downloads and hashes (this refresh)

| File | Bytes | SHA-256 |
|---|---:|---|
| `AutoAtlas-CLI-v0.3.0-windows-x64.zip` | **3,502,342** | `2a351490215becf31d2d949e32f162daae30ef31af712c18eea96fa600734f1d` |
| `AutoAtlas-Studio-v0.3.0-windows-x64.zip` | **15,940,115** | `497e01a402e22292d0422f17a86047f6f1d11d82df13d5f36d04fdab926c41c9` |

Binaries inside the archives (also recorded in `manifest.json`):

- CLI `atlas.exe`: **10,532,002 bytes** · SHA-256 `a8db81737d3115948f736d5815783d6502d984649bb5a5f72442f9b3e0b50d93` · `--version` → `atlas 0.3.0` · `studio --help` includes `--open`
- Studio `autoatlas-desktop.exe`: **37,159,920 bytes** · SHA-256 `dc4b2a50d8393ba209daa679cd3ee64f76ab700349e2269537a01b2a30b25a90`
- Bundled `WebView2Loader.dll`: 160,880 bytes · SHA-256 `86545b66cdb0603bc26b626fb9ad610cb6e71f28d468f5ea66df23b03dda96d5` (unchanged)

The `ui/` folder in both zips (**5 files**, byte-identical to source `studio/`; `manifest.json` lists `ui[]` per artifact):

| File | Bytes | SHA-256 |
|---|---:|---|
| `ui/index.html` | 60,091 | `fd13f5f97e04f0c516e31a3e0cfac2277157b5a4a38c61ec5c9d50b346ad56ec` |
| `ui/style.css` | 171,555 | `ae0ec5c53240f567202df4509920137c71fa5269cc5fa19422c3b396bac21339` |
| `ui/app.js` | 383,527 | `86ff2ece782a7775c08821f189a402a064906740a02f5d05cb1b538771ee2a49` |
| `ui/demo-state.js` | 39,544 | `18f906032a1dd7f1ab4611a53e4b321458490ef676034715ef11460a39e59c17` |
| `ui/i18n.js` (new) | 98,382 | `ec4c9ac3f97f2a9cae75551f48e21bee7a6a019c13787ea7606b4af9241935a7` |

ZIP entries (standard forward slashes): CLI has **8** entries = `atlas.exe`, `LICENSE.txt`, `README.txt`, 5 × `ui/*`; Studio has **9** entries = `autoatlas-desktop.exe`, `WebView2Loader.dll`, `LICENSE.txt`, `README.txt`, 5 × `ui/*`.

Verify:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-release.ps1 -Release v0.3.0
# or manually:
Get-FileHash .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -Algorithm SHA256
Get-Content .\releases\v0.3.0\SHA256SUMS.txt
```

`SHA256SUMS.txt` covers the two zips; `manifest.json` also records the SHA-256 of the extracted binaries and `ui[]`.

## Bundled Studio UI (`ui/`, 5 files)

- Both zips contain `ui/` at the archive root (only 5 static files; no README/screenshots). After extraction: CLI has `ui\` next to `atlas.exe` (installer: `bin\ui\`); Studio has `ui\` next to `autoatlas-desktop.exe` (installer: `studio\ui\`). **Do not copy the exe alone**; extract the whole zip.
- Asset lookup (`src/studio.rs::find_studio_dir`): `AUTOATLAS_STUDIO_DIR` first; otherwise project-root `studio\` → exe-dir `ui\` / `studio\` → parent `ui` / `studio\ui` → source `CARGO_MANIFEST_DIR/studio` → cwd `studio\`. **A zip-only install prefers the extracted `ui\`**; no source checkout is needed.
- `atlas studio <project>` prints `assets: <dir>` on stdout, which shows the directory actually used.

## Install

**Recommended: Lite install** — source-repo `scripts/install.ps1` (in main `f05b15c`; **not inside the zips**). As the source README recommends, save the script to a file and run it (do not pipe a remote script straight into `iex`):

```powershell
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/APImonO/AutoAtlas/main/scripts/install.ps1" -OutFile "$env:TEMP\install-autoatlas.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "$env:TEMP\install-autoatlas.ps1" -Lite
```

Open a new terminal afterwards (so the User PATH applies): `atlas --version` → `atlas 0.3.0`; `atlas audit .`; `atlas studio . --open`.
`-NoPath` skips the PATH change; `-InstallDir <dir>` picks another directory; `-FromDirectory .\releases\v0.3.0` installs offline.
**Full install**: the same command without `-Lite` (the default is Full: CLI + Studio desktop shell).
**Enable opt-in auto-update**: append `-AutoUpdate` (e.g. `-Lite -AutoUpdate`); it is OFF by default. See source `docs/en/UPDATES.md`.

**Manual zip use:**

```powershell
Expand-Archive .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-CLI -Force
.\AutoAtlas-CLI\atlas.exe --version            # atlas 0.3.0
.\AutoAtlas-CLI\atlas.exe audit .
.\AutoAtlas-CLI\atlas.exe studio . --open      # browser Studio (default browser; needs ui\ next to the exe)

Expand-Archive .\releases\v0.3.0\AutoAtlas-Studio-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-Studio -Force
.\AutoAtlas-Studio\autoatlas-desktop.exe D:\path\to\your\project   # desktop shell; pass the project path (or set AUTOATLAS_PROJECT_ROOT)
```

## CLI archive contents (archive root, 8 entries)

- `atlas.exe`: AutoAtlas CLI v0.3.0 (281 tests; includes `--open`)
- `ui\index.html`, `ui\style.css`, `ui\app.js`, `ui\demo-state.js`, `ui\i18n.js`: bundled browser Studio assets (latest; bilingual)
- `README.txt`: quick usage (281 tests, Lite / `--open` / bilingual / auto-update, `proof` / `evidence` / `auto-*`, limits)
- `LICENSE.txt`: full Apache License 2.0 text

This archive does **not** include the demo/source repository. Quick checks after extraction (all exit 0):

```powershell
.\atlas.exe --version                       # atlas 0.3.0
.\atlas.exe studio --help                   # includes --open
.\atlas.exe proof --help                    # Change Proof MVP
.\atlas.exe proof verify --help             # self-integrity only
.\atlas.exe auto-prompt --help
.\atlas.exe auto-rewrite --help
.\atlas.exe evidence --help
.\atlas.exe auto-prompt .                   # read-only preview: prints a draft, writes nothing
.\atlas.exe studio . --port 4337            # assets: <exe dir>\ui
```

Main commands: `audit`, `badge`, `analyze`, `assess`, `gate`, `evidence`, `proof`, `auto-prompt`, `auto-rewrite`, `prompt`, `fix-prompt`, `rewrite`, `link`, `studio` (`--open` / `--port`), `mcp`, `baseline`.
`audit` / `gate`: exit `0` pass (incl. advisory), `1` BLOCKED or UNKNOWN, `2` usage/execution error. `proof verify`: `0` valid, `1` invalid/tampered, `2` unreadable or usage error.

## Studio archive contents (archive root, 9 entries)

- `autoatlas-desktop.exe` (Tauri 2 desktop shell embedding the Studio server; frameless window)
- `WebView2Loader.dll` (**must stay next to the exe**)
- `ui\index.html`, `ui\style.css`, `ui\app.js`, `ui\demo-state.js`, `ui\i18n.js` (**the `ui\` folder must stay next to the exe**; 5 files)
- `README.txt`
- `LICENSE.txt` (full Apache-2.0 text)

Requires Windows 10/11 x64 + Microsoft Edge WebView2 Runtime (usually present on Windows 11). A project path is **required** at launch; without one the shell falls back to the build machine's `examples/polyglot-demo`, which normally does not exist elsewhere. **The desktop shell is optional**: the Lite install (CLI zip only) provides the same Studio UI in a browser.

Studio capabilities in this release: file open/edit/save (baseHash 409 conflict dialog, 20 backups per file, history/restore, find/replace); structure canvas and policy/plan hash archive; prompt tasks; rewrite dialog and result panel; **audit badges and read-only evidence-chain Inspector; run selector with real before/after comparisons; module-level human review (records only); evidence-driven draft / Auto Rewrite panel with the 3-step guide (read-only preview → explicit save → explicit apply → explicit approval to run); Chinese/English language switch**; menus, resizable sidebars, floating panel dragging, Tauri window controls.

## Also part of this 281-test line (from 636a704)

- **C Studio UI (`/api/auto/draft|apply|rewrite`)**: `#auto-section` shows a read-only preview via `POST /api/auto/draft {write:false}` → explicit Save draft (writes `.autoatlas/auto/prompts/` only) → explicit Apply (expect-hash + yes) → explicit approval checkbox + agent command/limits → `POST /api/auto/rewrite`. No write and no agent by default; no LLM; a bad approval → 400 and no run is created.
- **Change Proof MVP**: `atlas proof [PATH] [--run <ID>] [--json] [--out <FILE>]` projects a recorded rewrite run into a deterministic `autoatlas.change_proof` v1 JSON; `atlas proof verify <FILE> [--json]` checks structure, internal consistency and proofHash offline (exit 0 valid, 1 invalid/tampered, 2 unreadable/usage). **Self-integrity only: not a cryptographic signature, not proof of origin/identity, and not a re-verification that the recorded facts are true.**
- **Evidence chain / review / drafts**: `atlas evidence` (read-only projection; demo 25 nodes / 10 evidence / 1 gap / 5 unknowns), B1/B2 evidence canvas, B3 before/after, B4 human review, C1/C2 `auto-prompt`, C4 `auto-rewrite`.
- **Entry / quality / integration**: `atlas audit`, `badge`; 7 language adapters; `verification.strict`; `--run-commands`, `--sarif`; structure policy; `atlas rewrite` (isolated / in-place snapshot rollback / Trust Guard); MCP stdio (10 tools); `atlas link`; CI templates.
- **Install / update scripts**: `scripts/install.ps1`, `scripts/update.ps1`, `test-install.ps1`, `test-update.ps1` (source repo main; not in the zips).

## Test / verification snapshot (2027-01-01, actually run on this machine)

- **Isolated-target builds** (the default `target\release\atlas.exe` was serving 4317/4318, so it was **not killed and not overwritten**):
  `CARGO_TARGET_DIR=%TEMP%\atlas-r5-target-cli` → `cargo build --release` **exit 0, 64.1s** → `atlas.exe` **10,532,002 B** (11:40:52 +08:00);
  `CARGO_TARGET_DIR=%TEMP%\atlas-r5-target-desktop` → `cargo build --release --manifest-path desktop/Cargo.toml` **exit 0, 172.5s** → `autoatlas-desktop.exe` **37,159,920 B** (11:42:41 +08:00);
  only the pre-existing GNU ld `.rsrc merge failure: multiple non-default manifests` warning (non-blocking). After the builds 4317/4318 were still owned by the original PIDs 41092/43908 and the default exe mtime was still 10:42:08.
- `cargo test` (clean `f05b15c`): **281 passed / 0 failed** (27 result lines, 16.8s, exit 0).
- **Isolated extraction checks** (`%TEMP%\autoatlas-r5-verify\{cli,studio}`; demo copy; cwd in TEMP; `AUTOATLAS_STUDIO_DIR` unset):
  - CLI: `assets: …\cli\ui`; `/` 200 (60,091 B = index.html); `/index.html`, `/app.js` (383,527 B), `/style.css` (171,555 B), `/demo-state.js` (39,544 B), **`/i18n.js` 200 (98,382 B)** all match the extracted `ui/` SHA-256; `/api/health` 200; `POST /api/auto/draft {"write":false}` → **200** (`written=false`, id `auto-ccb3ebcbc6da`, 64-hex hash), no `.autoatlas/auto` created; `--version` → `atlas 0.3.0`; `studio --help` includes `--open`; `proof --help` OK.
  - Desktop: started on **4319** (4317/4318 were occupied by the existing services; untouched); stdout **`assets: …\studio\ui`**, `[desktop] window ready: label="main" title="AutoAtlas Studio" 1600x1000`; `MainWindowTitle=AutoAtlas Studio`, Responding; CDP: `readyState=complete`, title `polyglot-demo · AutoAtlas Studio — 结构蓝图工作台`, `__TAURI__`, `is-desktop`, label `main`, 1600×1000 @1.5 DPR; **`#lang-select` exists with options [zh, en], current zh, `html lang=zh-CN`, `window.AutoAtlasI18n` present**; scripts order `i18n.js → demo-state.js → app.js`; `#auto-section` `data-auto-state=preview`; `fetch('/i18n.js')` 200 `text/javascript`, `/app.js` 200, `/api/health` 200; **after `AutoAtlasI18n.setLang('en')`: `html lang=en-US`, `#lang-select=en`, UI in English** (3-step guide `1 Review draft → 2 Save & apply → 3 Approve & run`); switched back to zh and closed via Tauri → process exited, 4319/9230 freed (4317/4318 still serving).
- **`verify-release.ps1 -Release v0.3.0`**: `OK AutoAtlas-CLI-v0.3.0-windows-x64.zip (3502342 bytes)`, `OK AutoAtlas-Studio-v0.3.0-windows-x64.zip (15940115 bytes)`, `ALL OK: 2 download(s) match SHA256SUMS.txt (+ manifest)`, exit 0.
- **`scripts/test-install.ps1 -FromDirectory <dist>\releases\v0.3.0`** (new zips): **`ALL PASS: 218 checks passed`** (exit 0, 34.6s; covers `-Lite` / `-AutoUpdate` / 5-file `ui\` / rollback / task cleanup / User PATH unchanged).
- **`scripts/test-update.ps1 -ReleaseDir <dist>\releases\v0.3.0`** (new zips): **`total=133 passed=133 failed=0`** (exit 0, 24.7s; `Task Scheduler exercised: yes (unique name, removed)`; real `%LOCALAPPDATA%\AutoAtlas` never created/modified; User PATH unchanged).

## Known limitations (read first)

- **Preview build, not code-signed**: SmartScreen may warn. **No NSIS/MSI installer, no single-instance.** Auto-update is **OFF by default** and only registers a per-user daily scheduled task (default 09:00, runs only while logged on) when you explicitly pass `-AutoUpdate` / `update.ps1 -RegisterAutoUpdate`; **no background service/tray, no machine-wide install, no signed update root, no delta/incremental patches**; the updater only does same-origin SHA-256 checking (not a signature); registration failure only warns and does not roll back the install.
- The desktop shell's default project root points at the build machine; after distribution **pass the project path** or set `AUTOATLAS_PROJECT_ROOT`. **The desktop shell is optional** (Lite = browser Studio).
- **Keep the bundled `ui\` (5 files) next to the executable** (CLI: next to `atlas.exe`; Studio: next to `autoatlas-desktop.exe`); do not copy only the exe. `AUTOATLAS_STUDIO_DIR` still overrides the asset directory.
- **`--open` automatic browser launch**: this round only checked `--help` and the source behaviour; **it was not actually triggered** (to avoid opening a browser window). Server and assets were verified without `--open`.
- **Change Proof is self-integrity only**: `atlas proof verify` is not a cryptographic signature, not proof of origin/identity, does not re-run verification and does not prove the recorded facts are true.
- **C3 not implemented**: no external LLM prompt rewriting; `auto-prompt` / `auto-rewrite` / `proof` call no model or network. `auto-rewrite` needs your own local agent CLI; **real Claude Code / Codex were not tested in this release** (tests use a Node fake agent). **CI must not call auto-rewrite.** No strong sandbox, no git/PR automation, no token/cost budget; `--in-place` is snapshot recovery only (hard kill/power loss cannot be rolled back).
- Human review (B4) is recorded only and does not change verdict/findings; B3 snapshots are summaries without patch text; old runs without before/after show "not recorded".
- Static assessment by default (`verification.strict: false`); with `strict: true`, required commands that were not measured → UNKNOWN; coverage/mutation/full semantic analysis not built in.
- **CI / AI-PR Guardian workflows were not tested on a hosted GitHub runner**; MCP was only tested locally with raw stdio, not with a real MCP client.
- This round's verification scope: isolated-target builds, 281 tests, `--help`/`--version`, extracted CLI server + five `ui` assets 200 + read-only `/api/auto/draft` 200, extracted desktop page load / `#lang-select` / `setLang('en')` / `#auto-section` preview / exit. The full click-through "save → apply → approve → fake agent" approval flow was not re-clicked in the release desktop (covered by source E2E/stub records). Online raw-URL install was not run this round (`test-install.ps1` 218 checks passed offline); GitHub Release assets are uploaded by the maintainer after this local build — verify downloads with `SHA256SUMS.txt`.
- **License: Apache License 2.0**; full text in repo root `LICENSE` and `LICENSE.txt` inside both zips. Third-party dependencies keep their own licenses.
- Built from `f05b15c0edeaf66b35ec081338da79b77c53e37f` (pushed, clean; only an untracked `advice.md` was not included in the build).
- Releases: <https://github.com/APImonO/AutoAtlas-releases/releases> (tag `v0.3.0-preview`) · Source: <https://github.com/APImonO/AutoAtlas>.
