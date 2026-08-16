#!/usr/bin/env bats
# scripts/tests/consolidate.bats
# Bats test suite for scripts/consolidate.sh
#
# Run with:
#   bats scripts/tests/consolidate.bats
#
# Requires Bats >= 1.0 (https://github.com/bats-core/bats-core)

# ---------------------------------------------------------------------------
# Helpers — locate the script relative to the workspace root, not the test file
# ---------------------------------------------------------------------------
SCRIPT_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/../.." && pwd)"
CONSOLIDATE_SH="${SCRIPT_DIR}/scripts/consolidate.sh"

# ---------------------------------------------------------------------------
# setup — create a per-test temporary sandbox directory
# ---------------------------------------------------------------------------
setup() {
  SANDBOX="$(mktemp -d)"
  export SANDBOX
}

# ---------------------------------------------------------------------------
# teardown — remove the sandbox
# ---------------------------------------------------------------------------
teardown() {
  rm -rf "$SANDBOX"
}

# ---------------------------------------------------------------------------
# Helper: source only the function definitions from consolidate.sh, skipping
# the main execution block and CLI argument parsing.
#
# Setting CONSOLIDATE_SOURCE_ONLY=true causes the script to skip both the
# argument-parsing while-loop and the main execution block, leaving all
# function definitions available in the current shell.
# ---------------------------------------------------------------------------
_source_functions() {
  export CONSOLIDATE_SOURCE_ONLY=true
  export DRY_RUN=false
  export CONFIRM_DELETE=false
  export LOG_FILE="${SANDBOX}/test-migration.log"
  export SELF_TEST=false

  # shellcheck source=/dev/null
  source "$CONSOLIDATE_SH"

  # Reset so subsequent direct invocations are not affected
  export CONSOLIDATE_SOURCE_ONLY=false
}

# ---------------------------------------------------------------------------
# @test "log_action writes correct format"
#
# Sources consolidate.sh, invokes log_action with known arguments, then
# verifies the resulting log line matches the expected format:
#   <ISO-8601-timestamp> <ACTION> <src> -> <dst> [REASON]
# ---------------------------------------------------------------------------
@test "log_action writes correct format" {
  _source_functions

  local log_file="${SANDBOX}/log_action_test.log"
  LOG_FILE="$log_file"

  # Call log_action with explicit arguments
  log_action "COPY" "part-1-frontend/src/App.tsx" "app/src/App.tsx" "test reason"

  # The log file must exist and contain exactly one line
  [[ -f "$log_file" ]]
  local line_count
  line_count="$(wc -l < "$log_file")"
  [[ "$line_count" -eq 1 ]]

  local logged_line
  logged_line="$(cat "$log_file")"

  # Verify the ACTION token is present
  echo "$logged_line" | grep -q "COPY"

  # Verify src -> dst format
  echo "$logged_line" | grep -q "part-1-frontend/src/App.tsx -> app/src/App.tsx"

  # Verify the REASON is wrapped in brackets
  echo "$logged_line" | grep -q "\[test reason\]"

  # Verify the timestamp looks like an ISO-8601 UTC timestamp
  # Expected prefix: YYYY-MM-DDTHH:MM:SSZ
  echo "$logged_line" | grep -qE "^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z"
}

# ---------------------------------------------------------------------------
# @test "log_action writes line without REASON when omitted"
# ---------------------------------------------------------------------------
@test "log_action writes line without REASON when omitted" {
  _source_functions

  local log_file="${SANDBOX}/log_action_no_reason.log"
  LOG_FILE="$log_file"

  log_action "DELETE" "part-3-bridge/" "-"

  [[ -f "$log_file" ]]
  local logged_line
  logged_line="$(cat "$log_file")"

  echo "$logged_line" | grep -q "DELETE"
  echo "$logged_line" | grep -q "part-3-bridge/ -> -"
  # Must NOT contain brackets when reason is empty
  ! echo "$logged_line" | grep -q "\["
}

# ---------------------------------------------------------------------------
# @test "dry_run_guard skips command when DRY_RUN=true"
# ---------------------------------------------------------------------------
@test "dry_run_guard skips command when DRY_RUN=true" {
  _source_functions

  DRY_RUN=true
  local sentinel="${SANDBOX}/should_not_exist"

  # touch would create the file; dry_run_guard should prevent it
  output="$(dry_run_guard touch "$sentinel")"

  # File must NOT have been created
  [[ ! -f "$sentinel" ]]

  # Output must include the [DRY-RUN] prefix
  echo "$output" | grep -q "\[DRY-RUN\]"
}

# ---------------------------------------------------------------------------
# @test "dry_run_guard executes command when DRY_RUN=false"
# ---------------------------------------------------------------------------
@test "dry_run_guard executes command when DRY_RUN=false" {
  _source_functions

  DRY_RUN=false
  local sentinel="${SANDBOX}/should_exist"

  dry_run_guard touch "$sentinel"

  # File MUST have been created
  [[ -f "$sentinel" ]]
}

# ---------------------------------------------------------------------------
# @test "--self-test flag prints stub message and exits 0"
# ---------------------------------------------------------------------------
@test "--self-test flag prints stub message and exits 0" {
  run bash "$CONSOLIDATE_SH" --self-test
  [[ "$status" -eq 0 ]]
  echo "$output" | grep -q "Self-test mode not yet fully implemented"
}

# ---------------------------------------------------------------------------
# @test "--dry-run flag prevents log file creation by phases"
# ---------------------------------------------------------------------------
@test "--dry-run flag is accepted without error" {
  # The script runs all phase stubs; with --dry-run it should still exit 0
  local log_file="${SANDBOX}/dryrun.log"
  run bash "$CONSOLIDATE_SH" --dry-run --log-file "$log_file"
  [[ "$status" -eq 0 ]]
}
