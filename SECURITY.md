# Security Policy

This skill is prompt-only. It does not require API keys, external packages, shell execution, or broad tool permissions.

## Review Before Installing

Agent skills can influence agents that have access to local files, tools, and terminals. Before installing any third-party skill:

1. Read `SKILL.md`.
2. Read install scripts before running them.
3. Avoid installing untrusted skills into agents with access to secrets or production systems.
4. Prefer project-level install before global install when testing.

## Reporting Issues

Open a GitHub issue with:

- A description of the issue.
- Steps to reproduce.
- A suggested fix if available.

Do not include secrets, tokens, customer data, or private prompts in public issues.
