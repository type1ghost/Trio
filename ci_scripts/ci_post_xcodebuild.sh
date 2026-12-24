#!/bin/bash
set -u

# Xcode Cloud invokes this after xcodebuild. Keep this hook diagnostic-only:
# it must not turn a completed archive/export into a second failure.
echo "Trio Xcode Cloud build summary"
echo "Workflow: ${CI_WORKFLOW:-unknown}"
echo "Product: ${CI_PRODUCT:-unknown}"
echo "Branch: ${CI_BRANCH:-unknown}"
echo "Commit: ${CI_COMMIT:-unknown}"
echo "Build number: ${CI_BUILD_NUMBER:-unknown}"
echo "Action: ${CI_XCODEBUILD_ACTION:-unknown}"
echo "xcodebuild exit code: ${CI_XCODEBUILD_EXIT_CODE:-unknown}"

if [[ -n "${CI_DERIVED_DATA_PATH:-}" ]]; then
  SUMMARY="${CI_DERIVED_DATA_PATH}/Trio-Xcode-Cloud-Build.txt"
  {
    echo "Workflow: ${CI_WORKFLOW:-unknown}"
    echo "Product: ${CI_PRODUCT:-unknown}"
    echo "Branch: ${CI_BRANCH:-unknown}"
    echo "Commit: ${CI_COMMIT:-unknown}"
    echo "Build number: ${CI_BUILD_NUMBER:-unknown}"
    echo "Action: ${CI_XCODEBUILD_ACTION:-unknown}"
    echo "xcodebuild exit code: ${CI_XCODEBUILD_EXIT_CODE:-unknown}"
  } > "$SUMMARY"
  echo "Build summary written to: $SUMMARY"
fi

exit 0
