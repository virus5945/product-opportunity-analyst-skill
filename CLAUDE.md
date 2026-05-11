# CLAUDE.md

This repository provides the `product-opportunity-analyst` skill.

## Use the Skill

When a user asks for product opportunity analysis, product idea selection, niche SaaS ideas, AI tool narrowing, MVP scope, pricing, landing page copy, or validation experiments, use the instructions in:

```text
skills/product-opportunity-analyst/SKILL.md
```

If this repository has been installed as a Claude Code skill folder, the root `SKILL.md` is also a valid entrypoint.

## Claude Code Install Notes

Personal install:

```bash
./scripts/install.sh --target claude
```

Project install:

```bash
./scripts/install.sh --target claude-project --repo /path/to/project
```

After installation, the skill can be invoked as:

```text
/product-opportunity-analyst
```

## Response Preferences

- Use the user's language.
- Be direct and practical.
- Rank options when there are multiple choices.
- State the purchase reason before discussing features.
- Include “do not build first” recommendations.
- Use validation before implementation.
