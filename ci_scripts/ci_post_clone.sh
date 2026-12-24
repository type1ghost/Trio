#!/bin/bash
set -euo pipefail

# Xcode Cloud runs this script after cloning the primary repository.
REPO_ROOT="${CI_PRIMARY_REPOSITORY_PATH:-$(cd "$(dirname "$0")/.." && pwd)}"
cd "$REPO_ROOT"

if [[ -z "${TRIO_TEAM_ID:-}" ]]; then
  echo "error: Missing Xcode Cloud environment variable TRIO_TEAM_ID."
  echo "Set TRIO_TEAM_ID to your 10-character Apple Developer Team ID in the workflow's Environment settings."
  exit 1
fi

if [[ ! "${TRIO_TEAM_ID}" =~ ^[A-Z0-9]{10}$ ]]; then
  echo "error: TRIO_TEAM_ID must be the 10-character Apple Developer Team ID."
  exit 1
fi

# Config.xcconfig optionally includes this file from the repository root.
cat > ConfigOverride.xcconfig <<EOF
DEVELOPER_TEAM = ${TRIO_TEAM_ID}
EOF

# Xcode Cloud checks out a specific commit. Attach the CI branch name to that
# same commit so the existing BuildDetails build phase can record the branch.
if [[ -n "${CI_BRANCH:-}" ]]; then
  BRANCH_NAME="${CI_BRANCH#refs/heads/}"
  if git check-ref-format --branch "$BRANCH_NAME" >/dev/null 2>&1; then
    git checkout -B "$BRANCH_NAME" HEAD
  else
    echo "warning: CI_BRANCH is not a valid Git branch name; leaving checkout detached."
  fi
fi

# Initialize and pin every dependency to the gitlink recorded by this commit.
git submodule sync --recursive
git submodule update --init --recursive

if git submodule status --recursive | grep -qE '^-'; then
  echo "error: One or more Git submodules were not initialized."
  git submodule status --recursive
  exit 1
fi

echo "Trio Xcode Cloud clone setup complete."
echo "Branch: ${CI_BRANCH:-unknown}"
echo "Commit: ${CI_COMMIT:-$(git rev-parse HEAD)}"
echo "Submodules:"
git submodule status --recursive
