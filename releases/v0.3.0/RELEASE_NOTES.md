# AutoAtlas v0.3.0-preview — Release Notes

- **发布日期**：2026-12-31（Asia/Shanghai）
- **平台**：Windows x64
- **通道**：preview / 评估版（未代码签名）
- **来源**：源码仓库 <https://github.com/APImonO/AutoAtlas>，commit `f364ecc547a03462fedc46c9c9ef7f70a3dcc9c5`（tag `v0.3.0-preview`）；2026-12-31

## 下载与哈希

| 文件 | 字节 | SHA-256 |
|---|---:|---|
| `AutoAtlas-CLI-v0.3.0-windows-x64.zip` | 2,854,614 | `e98424192b0c52c433175574180eb301ed1ff4e14591eb7a8b4b9a88ac200217` |
| `AutoAtlas-Studio-v0.3.0-windows-x64.zip` | 13,404,780 | `11c758f8c88d54b7f7bc9e1d0b26bb9549569500fb2079b904f2bf6ce4451cfd` |

解包后二进制（也记录在 manifest.json）：

- CLI `atlas.exe`：8,851,011 bytes · SHA-256 `6cf0d81f8c5e5ed2ed3a5565c5a14ff8a7b56ab5701af5d85e513972a6344799` · `--version` → `atlas 0.3.0`
- Studio `autoatlas-desktop.exe`：33,730,191 bytes · SHA-256 `a59ddbab7ecce9a6b2fe10c39c1bdbfe2276441c2bdf31be7bbed4184174ad9c`
- Studio 附带 `WebView2Loader.dll`：160,880 bytes · SHA-256 `86545b66cdb0603bc26b626fb9ad610cb6e71f28d468f5ea66df23b03dda96d5`

校验：`powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-release.ps1 -Release v0.3.0`

## CLI 包内容

- `atlas.exe`：AutoAtlas CLI v0.3.0
- `README.txt`：解包后最短使用说明
- `LICENSE.txt`：Apache License 2.0 完整条款

首次验证：
```powershell
Expand-Archive .\AutoAtlas-CLI-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-CLI -Force
.\AutoAtlas-CLI\atlas.exe --version
# 在你自己的仓库目录：
.\AutoAtlas-CLI\atlas.exe audit .
```
本包**不包含 demo 仓库 / 源码**。

主要命令：`audit`、`badge`、`analyze`、`assess`、`gate`、`prompt`、`fix-prompt`、`rewrite`、`link`、`studio`、`mcp`、`baseline`。

## Studio 包内容

- `autoatlas-desktop.exe`（Tauri 2 桌面壳，内嵌 Studio server）
- `WebView2Loader.dll`（必须与 exe 同目录）
- `README.txt`
- `LICENSE.txt`（Apache-2.0 完整条款）

启动（**必须传项目路径**）：
```powershell
Expand-Archive .\AutoAtlas-Studio-v0.3.0-windows-x64.zip -DestinationPath .\AutoAtlas-Studio -Force
.\AutoAtlas-Studio\autoatlas-desktop.exe D:\path\to\your\project
```
前置：Microsoft Edge WebView2 Runtime。无参数时会回退到编译机上的源码 `examples/polyglot-demo` 路径（分布式机器上通常不存在）。

## 本版包含

- 入口层：`atlas audit`（零配置摘要，exit 0/1/2 同 gate）、`atlas badge`（确定性 SVG；`--out` / `--from-json` / stdin / UTF-16 BOM）、AI-PR Guardian 文档与 workflow 示例、README 5 分钟首屏。
- 质量与信任：7 语言 import 级 adapter + TS baseUrl/paths 别名；`verification.strict` 与 required evidence coverage；外部命令 gates、SARIF 导入；structure policy（forbid/allow/lock）；planHash/baseCommit 不可变计划归档。
- 导入置信度（T1-1）：注释/字符串里的假 import 不再产生依赖；代码区 import 为 High，TS 动态 import/require 为 Medium；仅 High unresolved 走原 block 逻辑，Medium/Low 默认 advisory（`gates.unresolvedImportConfidence: warn|block|off`）。
- Auto Rewrite：agent-agnostic 闭环（隔离/原位快照回滚、Trust Guard：policy/baseline/structure-policy、SCOPE、预算；`--sarif` 输入快照）。
- Studio 桌面：文件打开/编辑；hash+baseHash 409 冲突对话框；每文件 20 份备份 + 历史恢复；当前文件查找/替换；结构画布与策略；执行改写对话框与结果面板；菜单/可调边栏/浮窗拖动。
- 接入：MCP stdio 10 工具；`atlas link` CLI；CI/Action/Guardian 模板（未托管 runner 实测）。

## 测试 / 验证快照

源码仓库在本构建时的 `cargo test`：**226 passed / 0 failed**（含 T1-1 adapter 导入置信度分级新增 45 项）；`cargo build --release` 成功。本 release 的 CLI 解包后实跑 `--version` → `atlas 0.3.0`，并实跑 `audit`（对源码 demo 得到 `BLOCKED` / exit 1，blocking 8 / advisory 1 / cycles 4 / boundary 4 / unresolved 0 / languages 4；CLI 包不含 demo）。桌面 release exe 实跑：`AutoAtlas Studio` 窗口、`http://127.0.0.1:4317/api/health` OK、首页 200、CDP `is-desktop`、`__TAURI__` 可用；退出正常。分发前再次核对 zip 解包后的 3 个二进制哈希与源 release 构建一致。

## 已知限制（请先读）

- **预览构建，未代码签名**：SmartScreen 可能拦截；没有安装器（NSIS/MSI）、自动更新、单实例、原生打开文件夹对话框。
- 桌面壳默认项目路径指向构建机；分发后**必须传项目路径**或设置 `AUTOATLAS_PROJECT_ROOT`。
- **未内置 LLM**：`atlas rewrite` 需要你提供外部 agent CLI（prompt 写 stdin、cwd 为工作区）；真实 Claude Code/Codex 等未在本发布实测，仅测试用 Node 假 agent。
- 无强 sandbox；无 git/PR 自动化；无 token/成本预算；`--in-place` 仅快照恢复（重目录/symlink 不覆盖；强杀/断电无法回滚）。
- CI / AI-PR Guardian workflow、MCP 工具只在本地做解析/原始 stdio 测试，**未在 GitHub 托管 runner / 真实 MCP 客户端实测**。
- 默认静态评估把未测当 PASS 的旧行为保留为 `strict:false`；`strict:true` 时 required 命令证据缺失 → UNKNOWN。coverage/mutation/完整语义未内建。
- **许可证：Apache License 2.0（Apache-2.0）**；完整条款见仓库根 `LICENSE` 与各 zip 内 `LICENSE.txt`。第三方依赖保留各自许可证。
- 版本号沿用源码 crate 的 0.3.0；本 release 已发布到 GitHub：<https://github.com/APImonO/AutoAtlas-releases/releases>，源码：<https://github.com/APImonO/AutoAtlas>（commit `f364ecc`，tag `v0.3.0-preview`）。
