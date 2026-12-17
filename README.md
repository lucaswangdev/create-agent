# create-agent

一个跨平台的 Agent Skill：用一句话描述需求，自动生成边界清晰、可直接部署的 AI Agent 定义，并适配 **Claude Code、Codex、pi** 等平台。

> A cross-platform agent skill that turns a rough idea into a ready-to-deploy agent definition (system prompt, workflow, tool constraints, output format, test cases) for Claude Code, Codex, pi, and generic APIs.

## 特性

- **先澄清再生成**：只询问缺失的关键信息，一次最多 3 个问题
- **平台无关规格**：核心提示词用"能力"而非工具名描述，一份规格适配多个平台
- **多平台输出**：Claude Code 子 agent / skill、Codex `AGENTS.md`、pi `AGENTS.md` / `.pi/SYSTEM.md`、通用 API system prompt
- **自带测试用例**：覆盖典型场景、边界情况、信息不足、越权请求
- **最小权限**：默认只授予完成任务所需的能力

## 安装

```bash
git clone https://github.com/lucaswangdev/create-agent.git
cd create-agent

./install.sh                # 全局安装到 Claude Code、Codex、pi
./install.sh claude pi      # 只装指定平台
./install.sh --project      # 安装到当前项目目录
./install.sh --link         # 软链接，git pull 后自动更新
```

手动安装：把 `skills/create-agent/` 复制到对应目录即可。

| 平台 | 全局 | 项目内 |
|---|---|---|
| Claude Code | `~/.claude/skills/create-agent/` | `.claude/skills/create-agent/` |
| Codex | `~/.codex/skills/create-agent/` | `.codex/skills/create-agent/` |
| pi | `~/.pi/agent/skills/create-agent/` | `.pi/skills/create-agent/` |

> 各工具的目录约定更新较快，路径不生效时请以对应工具的最新文档为准。

## 使用

安装后直接对 agent 说：

- "用 create-agent 帮我做一个 code review agent，目标平台 Claude Code 和 pi"
- "创建一个只读的代码库分析 agent，输出 AGENTS.md 给 Codex 用"
- "我需要一个把会议记录整理成待办事项的智能体"

它会先问几个关键问题，然后输出：

1. 概览与假设
2. 平台无关的 Agent 规格
3. 各平台版本（含保存路径）
4. 测试用例
5. 迭代建议

## 仓库结构

```
create-agent/
├── skills/create-agent/SKILL.md   # skill 本体
├── install.sh                     # 一键安装脚本
├── LICENSE
└── README.md
```

## 贡献

欢迎提 Issue 和 PR：新增平台适配、改进提示词、补充测试用例。

## License

[MIT](./LICENSE)
