# Agent Harness Compatibility

This project is designed to be easy for multiple coding agents and prompt harnesses to load.

## Compatibility Matrix

| Harness / Agent | Primary file used | Install mode | Notes |
|---|---|---|---|
| Claude Code | `SKILL.md` or `.claude/skills/product-opportunity-analyst/SKILL.md` | Personal or project skill | Use `./scripts/install.sh --target claude` or `--target claude-project`. |
| OpenClaw | `SKILL.md` inside a skill folder | Workspace, personal, or managed/local skill | Use `--target openclaw-workspace`, `--target openclaw-personal`, or `--target openclaw-managed`. |
| OpenAI Codex CLI | `AGENTS.md` plus referenced skill file | Project or global guidance | Use `--target codex-project` for best results. |
| Harness-style skill repository | `AGENTS.md`, `CLAUDE.md`, `.github/copilot-instructions.md`, `skills/*/SKILL.md` | Project context | Use `--target harness-project`. No Harness MCP server is required for this skill. |
| GitHub Copilot | `.github/copilot-instructions.md` | Project context | Also reference `skills/product-opportunity-analyst/SKILL.md` as file context when needed. |
| Cursor | `.cursor/rules/product-opportunity-analyst.mdc` | Project rule | Open the repository or copy the rule into your project. |

## Claude Code

Claude Code supports skill folders containing `SKILL.md`. This repository supports two install approaches.

### Personal Skill

```bash
./scripts/install.sh --target claude
```

This copies the skill to:

```text
~/.claude/skills/product-opportunity-analyst/SKILL.md
```

### Project Skill

```bash
./scripts/install.sh --target claude-project --repo /path/to/project
```

This copies the skill to:

```text
/path/to/project/.claude/skills/product-opportunity-analyst/SKILL.md
```

## OpenClaw

OpenClaw-compatible skill folders contain a `SKILL.md` file with YAML frontmatter and instructions.

### Workspace Skill

```bash
./scripts/install.sh --target openclaw-workspace --repo /path/to/workspace
```

Installs to:

```text
/path/to/workspace/skills/product-opportunity-analyst/SKILL.md
```

### Personal Agent Skill

```bash
./scripts/install.sh --target openclaw-personal
```

Installs to:

```text
~/.agents/skills/product-opportunity-analyst/SKILL.md
```

### Managed / Local Skill

```bash
./scripts/install.sh --target openclaw-managed
```

Installs to:

```text
~/.openclaw/skills/product-opportunity-analyst/SKILL.md
```

The skill frontmatter includes a single-line `metadata` JSON object so OpenClaw parsers that require single-line frontmatter keys can read it.

## OpenAI Codex CLI

Codex project instructions are provided through `AGENTS.md`.

### Project Install

```bash
./scripts/install.sh --target codex-project --repo /path/to/repo
```

This copies the `skills/` folder into the target repo and appends a small instruction block to `AGENTS.md` if needed.

### Global Guidance

```bash
./scripts/install.sh --target codex-global
```

This copies the skill to:

```text
~/.codex/skills/product-opportunity-analyst/SKILL.md
```

and appends a compact reference block to:

```text
~/.codex/AGENTS.md
```

Project install is usually more reliable than global install because the skill file is inside the active repository.

## Harness-Style Repository Layout

Some agent skill repositories use a workflow layout rather than a single prompt file:

```text
AGENTS.md
CLAUDE.md
.github/copilot-instructions.md
skills/<skill-name>/SKILL.md
```

This project supports that structure. To copy the structure into another repository:

```bash
./scripts/install.sh --target harness-project --repo /path/to/repo
```

This does not require the Harness platform or Harness MCP server. It simply gives multiple AI tools a consistent way to discover and reference the skill.

## Manual Reference Prompts

Use these when a tool does not automatically discover skills.

### Generic

```text
Using the instructions in skills/product-opportunity-analyst/SKILL.md, evaluate this product idea: ...
```

### Codex

```text
Read AGENTS.md and skills/product-opportunity-analyst/SKILL.md. Then generate 5 product directions for: ...
```

### Copilot / Cursor

```text
Use #file:skills/product-opportunity-analyst/SKILL.md as context and score this opportunity: ...
```

## Security Notes

This skill is prompt-only. It does not require API keys, install packages, execute shell commands, or grant tool permissions.

Still, treat third-party skills as untrusted content before installing them into an agent that has file or shell access. Review `SKILL.md` and the install script before running any command.
