# Product Opportunity Analyst Skill（产品机会分析 Skill）

这是一个适合开源到 GitHub 的智能体 Skill，用来帮助独立开发者、小团队、Agency 和早期 SaaS 创业者判断：

> 一个产品点子，到底有没有清晰的购买理由？

它的核心不是“做什么功能”，而是先回答：

```text
谁，在什么场景下，因为哪个痛点，愿意花多少钱，买一个能交付什么结果的工具？
```

## 能帮你做什么

- 生成适合小团队做的垂直工具方向。
- 判断一个 SaaS / AI 工具点子能不能做。
- 把宽泛想法收窄成具体购买理由。
- 设计 MVP、定价、落地页文案和验证路径。
- 找出现有土办法、第一批客户和最大风险。

## 安装

先 clone：

```bash
git clone https://github.com/virus5945/product-opportunity-analyst-skill.git
cd product-opportunity-analyst-skill
```

安装到 Claude Code 个人 Skill：

```bash
./scripts/install.sh --target claude
```

安装到 OpenClaw 个人 Skill：

```bash
./scripts/install.sh --target openclaw-personal
```

安装到 OpenClaw workspace：

```bash
./scripts/install.sh --target openclaw-workspace --repo /path/to/workspace
```

安装到 Codex 项目：

```bash
./scripts/install.sh --target codex-project --repo /path/to/repo
```

安装 Harness 风格的项目说明文件：

```bash
./scripts/install.sh --target harness-project --repo /path/to/repo
```

## 示例 Prompt

```text
我会写 Web App，也能接一些 AI API。我想做一个适合美国小型税务所的 B2B SaaS。请用 Product Opportunity Analyst Skill 给我 5 个方向，并按购买理由、MVP 难度、风险和可验证性排序。
```

## 输出会包含

- 一句话结论。
- 购买理由句。
- 目标用户。
- 用户现在的土办法。
- MVP 必做功能。
- 第一版不要做什么。
- 定价建议。
- 验证实验。
- 风险和避坑。
- 100 分评分表。

## 兼容

详见 `HARNESSES.md`。当前仓库提供：

- `SKILL.md`：可直接作为 Agent Skill 安装。
- `skills/product-opportunity-analyst/SKILL.md`：标准 skill 目录入口。
- `AGENTS.md`：Codex / 通用智能体项目说明。
- `CLAUDE.md`：Claude Code 项目说明。
- `.github/copilot-instructions.md`：GitHub Copilot 项目说明。
- `.cursor/rules/product-opportunity-analyst.mdc`：Cursor 风格规则。

## 安全边界

这个 Skill 不鼓励灰产、绕平台规则、账号规避、投资建议、自动交易、医疗诊断、法律或税务结论自动化等高风险方向。

在税务、金融、法律、医疗等领域，它会优先建议做：资料收集、流程状态、清单、提醒、证据留存、人工审核辅助，而不是替代专业判断。
