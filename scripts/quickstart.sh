#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="107"
SKILL_SLUG="tst-visual-regression-snapshots"
REPO_URL="https://github.com/vbc-official/tst-visual-regression-snapshots.git"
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
  printf '  - %s: %s\n' "Target Surfaces" "Pages, routes, or Storybook stories to capture."
  printf '  - %s: %s\n' "Viewports and Themes" "Exact widths/heights (e.g., 375x812 mobile, 1440x900 desktop) and color schemes."
  printf '  - %s: %s\n' "Dynamic Elements" "Clocks, charts, videos, or random IDs that require freezing or masking."
  printf '  - %s: %s\n' "Diff Threshold" "Acceptable pixel/ratio tolerance (`maxDiffPixelRatio`) for anti-aliasing."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Visual regression test spec with frozen animations and masked dynamic regions."
  printf '%s\n' "2. [ ] Baseline screenshots generated in a CI-compatible environment."
  printf '%s\n' "3. [ ] Multi-viewport coverage (desktop + mobile) for critical UI states."
  printf '%s\n' "4. [ ] Documented command and workflow for reviewing and updating baselines."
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
