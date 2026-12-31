# AutoAtlas Releases — CHANGELOG

## v0.3.0-preview — 2026-12-31（Windows x64）

首个分发的预览构建（CLI + Studio 桌面）。详细说明与校验和见 [releases/v0.3.0/RELEASE_NOTES.md](releases/v0.3.0/RELEASE_NOTES.md)。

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
