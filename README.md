# AutoAtlas Releases（分发仓库）

本仓库是 **AutoAtlas 的独立分发仓库**，只存放已构建并校验过的发布产物、校验和、下载索引与发布说明。
源码与开发文档在平行的源码仓库：`../AutoAtlas`（本仓库不是源码镜像）。

> **当前版本：v0.3.0-preview（Windows x64，构建快照 2026-12-31）**
> 这是一个**预览 / 评估构建**：未代码签名、无安装器、无自动更新；Windows SmartScreen 可能提示未知发布者。
> **许可证：Apache License, Version 2.0（Apache-2.0）**，见 [LICENSE](LICENSE)；两个 zip 内也各带 `LICENSE.txt`。
> 源码：<https://github.com/APImonO/AutoAtlas> · 本分发仓库：<https://github.com/APImonO/AutoAtlas-releases>
> **GitHub Release**：<https://github.com/APImonO/AutoAtlas-releases/releases/tag/v0.3.0-preview>（两个 zip 已作为附件上传，GitHub 记录的 SHA-256 与 `SHA256SUMS.txt` 一致）

## 下载

| 产物 | 内容 | 大小 | SHA-256 |
|---|---|---:|---|
| [AutoAtlas-CLI-v0.3.0-windows-x64.zip](releases/v0.3.0/AutoAtlas-CLI-v0.3.0-windows-x64.zip) | `atlas.exe` + `README.txt` + `LICENSE.txt` | 2,854,614 B | `e9842419…200217` |
| [AutoAtlas-Studio-v0.3.0-windows-x64.zip](releases/v0.3.0/AutoAtlas-Studio-v0.3.0-windows-x64.zip) | `autoatlas-desktop.exe` + `WebView2Loader.dll` + `README.txt` + `LICENSE.txt` | 13,404,780 B | `11c758f8…451cfd` |

完整哈希在 [releases/v0.3.0/SHA256SUMS.txt](releases/v0.3.0/SHA256SUMS.txt)；机器可读信息在 [manifest.json](releases/v0.3.0/manifest.json) 与 [releases/latest.json](releases/latest.json)。
发布说明：[releases/v0.3.0/RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)。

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

## 安装 / 使用

### CLI（`atlas.exe`）

```powershell
Expand-Archive .\releases\v0.3.0\AutoAtlas-CLI-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-CLI -Force
.\AutoAtlas-CLI\atlas.exe --version            # atlas 0.3.0

# 零配置一次看结果（在你要检查的仓库里）
.\AutoAtlas-CLI\atlas.exe audit .
.\AutoAtlas-CLI\atlas.exe audit . --json > audit.json

# 生成可分享徽章
.\AutoAtlas-CLI\atlas.exe badge --from-json audit.json --out badge.svg

# 其他主要入口（详见源码仓库 README）
.\AutoAtlas-CLI\atlas.exe gate . --quiet
.\AutoAtlas-CLI\atlas.exe prompt . --goal "..." --module <module>
.\AutoAtlas-CLI\atlas.exe fix-prompt . --print
.\AutoAtlas-CLI\atlas.exe rewrite . --agent-cmd "<your-agent-command>" --max-attempts 3
.\AutoAtlas-CLI\atlas.exe link . --check
```

- `audit` / `gate` 退出码：`0` 通过（含 advisory）、`1` BLOCKED 或 UNKNOWN、`2` 用法/执行错误；`badge` 是渲染器，成功生成即 `0`。
- CLI 归档**不包含** demo 仓库；请对你自己的项目运行，或用 `git clone` 源码仓库获取 `examples/`。
- `rewrite` 是 **agent-agnostic** runner（把 prompt 写入 stdin，调用你提供的 coding-agent CLI，并在隔离副本/快照保护下重验）；**不内置 LLM**，真实 agent 未在本发布中实测。
- `--run-commands` / `--sarif` 等 opt-in 选项需要你明确传入；默认静态评估。

### AutoAtlas Studio（桌面端）

```powershell
Expand-Archive .\releases\v0.3.0\AutoAtlas-Studio-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-Studio -Force
.\AutoAtlas-Studio\autoatlas-desktop.exe D:\path\to\your\project
```

- **必须把项目根目录作为参数传入**（或设置环境变量 `AUTOATLAS_PROJECT_ROOT`）。不带参数时桌面壳会回退到编译机上的 `examples/polyglot-demo` 路径，在别的机器上通常不可用。
- 保持 `WebView2Loader.dll` 与 `autoatlas-desktop.exe` 同目录。
- 需要 **Microsoft Edge WebView2 Runtime**（Windows 11 通常自带；缺失时从 Microsoft 安装）。
- 无边框窗口：顶栏空白处拖动、双击最大化、右上角自绘最小化/最大化/关闭；支持文件打开/编辑/保存冲突 409/备份历史与恢复、结构策略与计划编译、执行改写对话框、Plan/Task Prompt 等。
- 无安装器、无单实例、无自动更新、无代码签名；不会自动修改你的源码，除非你在「执行改写」里显式选择原位模式并确认（失败/违规会回滚）。

## 仓库结构

```
AutoAtlas-releases/
├─ README.md                 本文件（下载/校验/使用）
├─ CHANGELOG.md              版本摘要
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

- 构建快照：源码仓库 <https://github.com/APImonO/AutoAtlas>，commit `f364ecc547a03462fedc46c9c9ef7f70a3dcc9c5`（tag `v0.3.0-preview`）；2026-12-31，含 T1-1 导入置信度、Apache-2.0 许可、226 本地测试。以该 commit + 产物 SHA-256 标识。
- CLI 由源码 `cargo build --release` 生成（`atlas.exe` v0.3.0）；Studio 由 `cargo build --release --manifest-path desktop/Cargo.toml` 生成（随后用此 exe 实跑验证窗口/健康检查/退出）。
- 本仓库**不含源码**；版本内容/已知限制以本仓库 `RELEASE_NOTES.md` 与源码仓库文档为准。

## 发布流程（后续版本）

1. 在源码仓库更新版本号、构建并实跑验证（CLI `--version`/`audit`；桌面壳窗口 + `/api/health` + 退出）。
2. 新建 `releases/vX.Y.Z/`，放 zip 与各 `README.txt`；重算 `SHA256SUMS.txt` 与 `manifest.json`（记录 zip、解包后二进制哈希、大小、构建命令、源码 commit 或说明其缺失）。
3. 更新 `releases/latest.json`、本 README 的版本/下载表、`CHANGELOG.md` 与 `RELEASE_NOTES.md`。
4. 运行 `scripts/verify-release.ps1 -Release vX.Y.Z`；再 `git add` / `git commit` / `git tag vX.Y.Z`。
5. 如推到 GitHub：创建 `vX.Y.Z` Release 并把两个 zip 作为附件上传（附件必须与 `SHA256SUMS.txt` 一致）；LICENSE 与 zip 内 `LICENSE.txt` 一并保持更新。

## 已知限制（本轮 v0.3.0-preview）

- 仅 **Windows x64**；CLI 与桌面均为未签名的预览构建。无安装器/NSIS/MSI、无自动更新、无单实例、无原生“打开文件夹/最近项目”对话框（桌面版用启动参数传项目根）。
- 桌面壳默认项目根指向构建机路径，分发后**请显式传项目路径**。
- 未内置 LLM；Auto Rewrite 需你自带 agent CLI；真实 Claude Code/Codex 未实测；无强 sandbox；无 git/PR 自动化；无 token/成本预算。
- CI 工作流模板 / MCP 工具未在真实 GitHub 托管 runner / 真实 MCP 客户端实测；MCP 仍建议本地受信任客户端使用。
- 质量评估默认静态；`verification.strict` 是显式 opt-in；coverage/mutation 等未内建。
- 许可证：**Apache-2.0**（见 [LICENSE](LICENSE)）；再分发须遵守 Apache-2.0（保留版权与许可证声明、修改文件注明变更等）。第三方依赖保留各自许可证。
