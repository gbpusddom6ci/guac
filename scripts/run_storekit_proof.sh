#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT_PATH="$ROOT_DIR/NightForecast/NightForecast.xcodeproj"
SCHEME="NightForecast"
TEST_TARGET="NightForecastTests/NightForecastStoreTests"
RESULT_BUNDLE_PATH="${RESULT_BUNDLE_PATH:-/tmp/NightForecast-StoreKitProof-$(date +%Y%m%d-%H%M%S).xcresult}"
DERIVED_DATA_PATH="${DERIVED_DATA_PATH:-$(mktemp -d /tmp/nightforecast-storekit-proof-derived-XXXXXX)}"

choose_simulator_id() {
  if [[ -n "${SIMULATOR_ID:-}" ]]; then
    echo "$SIMULATOR_ID"
    return 0
  fi

  local preferred_name="${SIMULATOR_NAME:-NightForecast QA Fresh 16e}"
  local matched_id

  matched_id="$(xcrun simctl list devices available | awk -F '[()]' -v name="$preferred_name" '$0 ~ name { print $2; exit }')"
  if [[ -n "$matched_id" ]]; then
    echo "$matched_id"
    return 0
  fi

  matched_id="$(xcrun simctl list devices available | awk -F '[()]' '/iPhone/ { print $2; exit }')"
  if [[ -n "$matched_id" ]]; then
    echo "$matched_id"
    return 0
  fi

  echo "No available iPhone simulator was found." >&2
  exit 1
}

boot_if_needed() {
  local simulator_id="$1"

  if ! xcrun simctl list devices | rg -q "${simulator_id}.*Booted"; then
    xcrun simctl boot "$simulator_id" >/dev/null 2>&1 || true
  fi

  xcrun simctl bootstatus "$simulator_id" -b
}

main() {
  local simulator_id
  simulator_id="$(choose_simulator_id)"
  xcrun simctl shutdown all >/dev/null 2>&1 || true
  boot_if_needed "$simulator_id"

  rm -rf "$RESULT_BUNDLE_PATH"

  echo "Running StoreKit proof tests on simulator: $simulator_id"
  echo "Result bundle: $RESULT_BUNDLE_PATH"
  echo "Derived data: $DERIVED_DATA_PATH"

  xcodebuild test \
    -project "$PROJECT_PATH" \
    -scheme "$SCHEME" \
    -destination "id=$simulator_id" \
    -derivedDataPath "$DERIVED_DATA_PATH" \
    -only-testing:"$TEST_TARGET" \
    -resultBundlePath "$RESULT_BUNDLE_PATH" \
    CODE_SIGNING_ALLOWED=NO

  echo
  echo "StoreKit proof completed successfully."
  echo "xcresult: $RESULT_BUNDLE_PATH"
}

main "$@"
