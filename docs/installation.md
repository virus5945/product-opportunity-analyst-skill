# Installation Guide

## Claude Code

Personal:

```bash
./scripts/install.sh --target claude
```

Project:

```bash
./scripts/install.sh --target claude-project --repo /path/to/project
```

## OpenClaw

Workspace:

```bash
./scripts/install.sh --target openclaw-workspace --repo /path/to/workspace
```

Personal:

```bash
./scripts/install.sh --target openclaw-personal
```

Managed/local:

```bash
./scripts/install.sh --target openclaw-managed
```

## Codex

Project:

```bash
./scripts/install.sh --target codex-project --repo /path/to/repo
```

Global:

```bash
./scripts/install.sh --target codex-global
```

## Harness-Style Project

```bash
./scripts/install.sh --target harness-project --repo /path/to/repo
```

## Manual Copy

Copy the canonical skill folder:

```bash
cp -R skills/product-opportunity-analyst /target/skill/root/product-opportunity-analyst
```

The destination should contain:

```text
product-opportunity-analyst/SKILL.md
```
