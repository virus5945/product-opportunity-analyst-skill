#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="product-opportunity-analyst"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
SRC_SKILL_DIR="${REPO_DIR}/skills/${SKILL_NAME}"

TARGET=""
TARGET_REPO="$(pwd)"

usage() {
  cat <<EOF
Usage: ./scripts/install.sh --target <target> [--repo /path/to/repo]

Targets:
  claude               Install as a personal Claude Code skill (~/.claude/skills/${SKILL_NAME})
  claude-project       Install as a project Claude Code skill (<repo>/.claude/skills/${SKILL_NAME})
  openclaw-workspace   Install as an OpenClaw workspace skill (<repo>/skills/${SKILL_NAME})
  openclaw-personal    Install as an OpenClaw personal agent skill (~/.agents/skills/${SKILL_NAME})
  openclaw-managed     Install as an OpenClaw managed/local skill (~/.openclaw/skills/${SKILL_NAME})
  codex-project        Copy skill into a project and add/append AGENTS.md guidance
  codex-global         Copy skill into ~/.codex/skills and append ~/.codex/AGENTS.md guidance
  harness-project      Copy skills + AGENTS.md + CLAUDE.md + Copilot/Cursor instructions into a project
  all-personal         Install Claude personal + OpenClaw personal + Codex global guidance

Examples:
  ./scripts/install.sh --target claude
  ./scripts/install.sh --target openclaw-workspace --repo /path/to/workspace
  ./scripts/install.sh --target codex-project --repo /path/to/repo
EOF
}

copy_dir() {
  local src="$1"
  local dest="$2"
  local src_real dest_real
  src_real="$(cd "$src" && pwd)"
  mkdir -p "$dest"
  dest_real="$(cd "$dest" && pwd)"
  if [[ "$src_real" == "$dest_real" ]]; then
    echo "Already in place: ${dest}"
    return 0
  fi
  rm -rf "${dest:?}"/*
  cp -R "$src"/. "$dest"/
  echo "Installed ${SKILL_NAME} -> ${dest}"
}

copy_file_if_absent_or_append_marker() {
  local src="$1"
  local dest="$2"
  local marker="$3"
  local block="$4"
  mkdir -p "$(dirname "$dest")"
  if [[ ! -f "$dest" ]]; then
    cp "$src" "$dest"
    echo "Created ${dest}"
  elif grep -q "$marker" "$dest"; then
    echo "Already configured: ${dest}"
  else
    printf "\n%s\n" "$block" >> "$dest"
    echo "Appended guidance to ${dest}"
  fi
}

install_codex_project() {
  local repo_path="$1"
  copy_dir "${SRC_SKILL_DIR}" "${repo_path}/skills/${SKILL_NAME}"
  local block
  block=$(cat <<EOF

<!-- product-opportunity-analyst:start -->
## Product Opportunity Analyst Skill

When evaluating product ideas, niche SaaS opportunities, AI tools, automation workflows, MVP scope, pricing, landing page copy, or validation plans, read and follow:

\`\`\`text
skills/${SKILL_NAME}/SKILL.md
\`\`\`

Always identify the buyer, workflow, purchase reason, current workaround, MVP boundary, pricing hypothesis, validation plan, and risks.
<!-- product-opportunity-analyst:end -->
EOF
)
  copy_file_if_absent_or_append_marker "${REPO_DIR}/AGENTS.md" "${repo_path}/AGENTS.md" "product-opportunity-analyst:start" "$block"
}

install_codex_global() {
  local codex_home="${CODEX_HOME:-${HOME}/.codex}"
  mkdir -p "${codex_home}/skills"
  copy_dir "${SRC_SKILL_DIR}" "${codex_home}/skills/${SKILL_NAME}"
  local dest="${codex_home}/AGENTS.md"
  local block
  block=$(cat <<EOF

<!-- product-opportunity-analyst:start -->
## Product Opportunity Analyst Skill

When the user asks about product ideas, niche SaaS, AI tools, automation workflows, MVP scope, pricing, landing page copy, or validation plans, use the Product Opportunity Analyst process.

If accessible, read:

\`\`\`text
${codex_home}/skills/${SKILL_NAME}/SKILL.md
\`\`\`

Core rule: a product is a purchase reason. Identify the exact buyer, workflow, pain, current workaround, paid outcome, MVP boundary, pricing hypothesis, validation plan, and risks.
<!-- product-opportunity-analyst:end -->
EOF
)
  if [[ ! -f "$dest" ]]; then
    printf "%s\n" "$block" > "$dest"
    echo "Created ${dest}"
  elif grep -q "product-opportunity-analyst:start" "$dest"; then
    echo "Already configured: ${dest}"
  else
    printf "\n%s\n" "$block" >> "$dest"
    echo "Appended guidance to ${dest}"
  fi
}

install_harness_project() {
  local repo_path="$1"
  copy_dir "${SRC_SKILL_DIR}" "${repo_path}/skills/${SKILL_NAME}"
  mkdir -p "${repo_path}/.github" "${repo_path}/.cursor/rules"
  local agents_block claude_block
  agents_block=$(cat <<EOF

<!-- product-opportunity-analyst:start -->
## Product Opportunity Analyst Skill

When evaluating product ideas, niche SaaS opportunities, AI tools, automation workflows, MVP scope, pricing, landing page copy, or validation plans, read and follow:

\`\`\`text
skills/${SKILL_NAME}/SKILL.md
\`\`\`
<!-- product-opportunity-analyst:end -->
EOF
)
  claude_block=$(cat <<EOF

<!-- product-opportunity-analyst:start -->
## Product Opportunity Analyst Skill

Use \`skills/${SKILL_NAME}/SKILL.md\` for product opportunity analysis, MVP scope, pricing, landing page copy, and validation plans.
<!-- product-opportunity-analyst:end -->
EOF
)
  copy_file_if_absent_or_append_marker "${REPO_DIR}/AGENTS.md" "${repo_path}/AGENTS.md" "product-opportunity-analyst/SKILL.md" "$agents_block"
  copy_file_if_absent_or_append_marker "${REPO_DIR}/CLAUDE.md" "${repo_path}/CLAUDE.md" "product-opportunity-analyst" "$claude_block"
  cp "${REPO_DIR}/.github/copilot-instructions.md" "${repo_path}/.github/copilot-instructions.md"
  cp "${REPO_DIR}/.cursor/rules/product-opportunity-analyst.mdc" "${repo_path}/.cursor/rules/product-opportunity-analyst.mdc"
  echo "Installed Harness-style project files -> ${repo_path}"
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="${2:-}"
      shift 2
      ;;
    --repo)
      TARGET_REPO="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [[ -z "$TARGET" ]]; then
  usage
  exit 1
fi

if [[ ! -d "$SRC_SKILL_DIR" ]]; then
  echo "Cannot find source skill directory: ${SRC_SKILL_DIR}" >&2
  exit 1
fi

case "$TARGET" in
  claude)
    copy_dir "$SRC_SKILL_DIR" "${HOME}/.claude/skills/${SKILL_NAME}"
    ;;
  claude-project)
    copy_dir "$SRC_SKILL_DIR" "${TARGET_REPO}/.claude/skills/${SKILL_NAME}"
    ;;
  openclaw-workspace)
    copy_dir "$SRC_SKILL_DIR" "${TARGET_REPO}/skills/${SKILL_NAME}"
    ;;
  openclaw-personal)
    copy_dir "$SRC_SKILL_DIR" "${HOME}/.agents/skills/${SKILL_NAME}"
    ;;
  openclaw-managed)
    copy_dir "$SRC_SKILL_DIR" "${HOME}/.openclaw/skills/${SKILL_NAME}"
    ;;
  codex-project)
    install_codex_project "$TARGET_REPO"
    ;;
  codex-global)
    install_codex_global
    ;;
  harness-project)
    install_harness_project "$TARGET_REPO"
    ;;
  all-personal)
    copy_dir "$SRC_SKILL_DIR" "${HOME}/.claude/skills/${SKILL_NAME}"
    copy_dir "$SRC_SKILL_DIR" "${HOME}/.agents/skills/${SKILL_NAME}"
    install_codex_global
    ;;
  *)
    echo "Unsupported target: ${TARGET}" >&2
    usage
    exit 1
    ;;
esac
