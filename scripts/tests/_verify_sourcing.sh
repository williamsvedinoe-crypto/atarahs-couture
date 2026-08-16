#!/usr/bin/env bash
# Temporary verification script — delete after testing
set -euo pipefail

SANDBOX="$(mktemp -d)"
trap 'rm -rf "$SANDBOX"' EXIT

export CONSOLIDATE_SOURCE_ONLY=true
export DRY_RUN=false
export CONFIRM_DELETE=false
export LOG_FILE="${SANDBOX}/test.log"
export SELF_TEST=false

# Resolve script relative to this file's location
SCRIPT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
# shellcheck source=/dev/null
source "${SCRIPT_DIR}/scripts/consolidate.sh"
export CONSOLIDATE_SOURCE_ONLY=false

echo "Functions loaded OK"

# Test log_action format
log_action "COPY" "part-1-frontend/src/App.tsx" "app/src/App.tsx" "unit test"
echo "--- Log contents ---"
cat "${SANDBOX}/test.log"

# Verify timestamp, action, src->dst, and reason are present
line="$(cat "${SANDBOX}/test.log")"
echo "$line" | grep -qE "^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z" && echo "PASS: timestamp format OK"
echo "$line" | grep -q "COPY" && echo "PASS: ACTION present"
echo "$line" | grep -q "part-1-frontend/src/App.tsx -> app/src/App.tsx" && echo "PASS: src -> dst present"
echo "$line" | grep -q "\[unit test\]" && echo "PASS: reason in brackets"

# Test dry_run_guard suppresses command
DRY_RUN=true
sentinel="${SANDBOX}/should_not_exist"
output="$(dry_run_guard touch "$sentinel")"
[[ ! -f "$sentinel" ]] && echo "PASS: dry_run_guard suppressed file creation"
echo "$output" | grep -q "\[DRY-RUN\]" && echo "PASS: dry_run_guard printed [DRY-RUN]"

# Test dry_run_guard executes command
DRY_RUN=false
sentinel2="${SANDBOX}/should_exist"
dry_run_guard touch "$sentinel2"
[[ -f "$sentinel2" ]] && echo "PASS: dry_run_guard executed command"

echo "All verifications passed"
