#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

fail() {
  echo "FAIL: $1" >&2
  exit 1
}

[[ -f "SKILL.md" ]] || fail "Root SKILL.md missing"
[[ -f "skills/product-opportunity-analyst/SKILL.md" ]] || fail "Canonical SKILL.md missing"
[[ -f "AGENTS.md" ]] || fail "AGENTS.md missing"
[[ -f "CLAUDE.md" ]] || fail "CLAUDE.md missing"
[[ -f "HARNESSES.md" ]] || fail "HARNESSES.md missing"

grep -q "^name: product-opportunity-analyst" "skills/product-opportunity-analyst/SKILL.md" || fail "Skill name missing"
grep -q "^description:" "skills/product-opportunity-analyst/SKILL.md" || fail "Skill description missing"

bash -n scripts/install.sh || fail "install.sh syntax error"

printf "OK: repository files verified.\n"
