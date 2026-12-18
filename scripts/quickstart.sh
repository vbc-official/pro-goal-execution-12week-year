#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="485"
SKILL_SLUG="pro-goal-execution-12week-year"
REPO_URL="https://github.com/vbc-official/pro-goal-execution-12week-year.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "1-3 Priority Outcomes" "The top 1 to 3 concrete goals to achieve in the next 12 weeks and why they matter."
  printf '  - %s: %s\n' "Weekly Time Capacity" "Realistic hours per week available for sprint tactics outside baseline obligations."
  printf '  - %s: %s\n' "Current Baseline Metrics" "Starting point for each goal (e.g., current subscribers, revenue, portfolio projects, fitness baseline)."
  printf '  - %s: %s\n' "Accountability Setup" "Solo review, accountability partner, or weekly peer check-in group."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] 1-to-3 Goal 12-Week Blueprint with Lag and Lead indicators."
  printf '%s\n' "2. [ ] Week-by-week tactical execution matrix (Weeks 1-12)."
  printf '%s\n' "3. [ ] Automated/printable Weekly Execution Scorecard targeting >=85%."
  printf '%s\n' "4. [ ] Weekly Accountability Meeting (WAM) agenda and Week 13 retrospective template."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
