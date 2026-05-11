# Product Opportunity Analyst Skill

A reusable agent skill for evaluating niche SaaS, AI tools, automations, and agent workflows through one practical lens:

> A product is a purchase reason.

This skill helps independent builders and small teams move from vague ideas to a specific buyer, workflow, purchase reason, MVP boundary, pricing hypothesis, and validation plan.

It is intentionally neutral and open-source friendly. It does not depend on any author, course, framework, or paid community.

## What It Does

Use it to answer questions like:

- What tool should I build?
- Is this product idea worth building?
- How should I narrow this AI tool idea?
- Who would pay for this?
- What should the MVP include?
- What should I avoid building first?
- How should I price and validate it?
- What landing page copy should I use?

## Core Output

The skill pushes every idea into this sentence:

```text
[Specific buyer] in [specific scenario], because [pain/loss/risk],
would pay [price/budget] for a tool that [delivers measurable outcome].
```

If this sentence cannot be written clearly, the idea is not ready to build.

## Repository Layout

```text
.
├── SKILL.md                                      # Root entrypoint for direct skill-folder installs
├── skills/product-opportunity-analyst/SKILL.md   # Canonical Agent Skill entrypoint
├── AGENTS.md                                    # Codex / agent project instructions
├── CLAUDE.md                                    # Claude Code project instructions
├── HARNESSES.md                                 # Compatibility and installation notes
├── .github/copilot-instructions.md              # GitHub Copilot instructions
├── .cursor/rules/product-opportunity-analyst.mdc # Cursor-style rule
├── templates/                                   # Reusable worksheets
└── scripts/                                     # Install and verify scripts
```

## Quick Install

Clone the repository first:

```bash
git clone https://github.com/virus5945/product-opportunity-analyst-skill.git
cd product-opportunity-analyst-skill
```

Install for Claude Code personal use:

```bash
./scripts/install.sh --target claude
```

Install for OpenClaw personal use:

```bash
./scripts/install.sh --target openclaw-personal
```

Install for an OpenClaw workspace:

```bash
./scripts/install.sh --target openclaw-workspace --repo /path/to/workspace
```

Install for a Codex project:

```bash
./scripts/install.sh --target codex-project --repo /path/to/repo
```

Install global Codex guidance:

```bash
./scripts/install.sh --target codex-global
```

Install the Harness-style project files into another repository:

```bash
./scripts/install.sh --target harness-project --repo /path/to/repo
```

## Direct Agent Usage

### Claude Code

After personal installation, invoke it directly:

```text
/product-opportunity-analyst Evaluate this idea: an AI tool for tax document collection.
```

Or ask naturally:

```text
I am a solo developer. What niche SaaS tool should I build for small accounting firms?
```

### OpenClaw

Install the skill into a workspace or personal skill directory, then ask:

```text
Use the product-opportunity-analyst skill to score this idea and define an MVP.
```

### OpenAI Codex CLI

Codex uses `AGENTS.md` project instructions. For best results, install the skill into the target repository:

```bash
./scripts/install.sh --target codex-project --repo /path/to/repo
cd /path/to/repo
codex "Using the Product Opportunity Analyst skill, narrow this product idea: ..."
```

### Harness-Style Skill Repositories

This repository follows the same practical pattern used by structured skill libraries: top-level agent instructions plus individual skill files under `skills/`. See `HARNESSES.md` for details.

## Example Prompt

```text
I can build web apps and simple AI automations. I want a B2B SaaS idea for small tax firms in the US. Give me 5 options, score them, and pick the best MVP.
```

Expected output:

- Ranked product directions.
- Purchase-reason sentence for each direction.
- MVP boundary.
- First version “do not build” list.
- Pricing hypothesis.
- Validation plan.
- Risk assessment.

## Safety Boundaries

The skill is designed to avoid high-risk or gray-market ideas. It discourages:

- Account farming, ban evasion, fake identities, and platform deception.
- Financial trading advice or automated trading on behalf of users.
- Medical diagnosis or treatment decisions.
- Legal or tax conclusions without professional review.
- Large-scale scraping of private or restricted data.
- Hidden surveillance or credential collection.

For regulated domains, it favors intake, workflow, checklists, summarization with human review, deadline tracking, and evidence tracking.

## Verify

```bash
./scripts/verify.sh
```

## License

MIT. See `LICENSE`.
