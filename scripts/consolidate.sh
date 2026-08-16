#!/usr/bin/env bash
# scripts/consolidate.sh
# Migration script: consolidates the three-part monorepo into app/ and contracts/,
# and renames BIP7LIP8DAP → BimBimCycle throughout the repository.
#
# Usage:
#   ./scripts/consolidate.sh [--dry-run] [--confirm-delete] [--log-file PATH] [--self-test]
#
# Run from the workspace root.

set -euo pipefail

# ---------------------------------------------------------------------------
# Defaults — only set if not already exported by a caller (e.g. test harness)
# ---------------------------------------------------------------------------
DRY_RUN="${DRY_RUN:-false}"
CONFIRM_DELETE="${CONFIRM_DELETE:-false}"
LOG_FILE="${LOG_FILE:-migration.log}"
SELF_TEST="${SELF_TEST:-false}"

# ---------------------------------------------------------------------------
# CLI argument parsing
# Skipped when CONSOLIDATE_SOURCE_ONLY=true (used by the test harness to
# source function definitions without triggering argument parsing or the main
# execution block).
# ---------------------------------------------------------------------------
if [[ "${CONSOLIDATE_SOURCE_ONLY:-false}" != "true" ]]; then
while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    --confirm-delete)
      CONFIRM_DELETE=true
      shift
      ;;
    --log-file)
      if [[ -z "${2-}" ]]; then
        echo "ERROR: --log-file requires a PATH argument" >&2
        exit 1
      fi
      LOG_FILE="$2"
      shift 2
      ;;
    --self-test)
      SELF_TEST=true
      shift
      ;;
    *)
      echo "ERROR: Unknown argument: $1" >&2
      echo "Usage: $0 [--dry-run] [--confirm-delete] [--log-file PATH] [--self-test]" >&2
      exit 1
      ;;
  esac
done
fi

# ---------------------------------------------------------------------------
# log_action
#   Writes a structured log line to $LOG_FILE (and stdout).
#
#   Format: <timestamp> <ACTION> <src> -> <dst> [REASON]
#
#   Arguments:
#     $1 - ACTION  (e.g. COPY, SKIP_CONFLICT, RENAME_TEXT, SKIP_BINARY, DELETE,
#                        VERIFY_OK, VERIFY_FAIL)
#     $2 - src     (source path or "-" if not applicable)
#     $3 - dst     (destination path or "-" if not applicable)
#     $4 - REASON  (optional free-text reason; defaults to "")
# ---------------------------------------------------------------------------
log_action() {
  local action="${1:-UNKNOWN}"
  local src="${2:--}"
  local dst="${3:--}"
  local reason="${4:-}"
  local ts
  ts="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
  local line="${ts} ${action} ${src} -> ${dst}"
  if [[ -n "$reason" ]]; then
    line="${line} [${reason}]"
  fi
  echo "$line" | tee -a "$LOG_FILE"
}

# ---------------------------------------------------------------------------
# dry_run_guard
#   Execute a filesystem-mutating command only when --dry-run is NOT active.
#   When in dry-run mode, prints "[DRY-RUN] <command>" instead.
#
#   Usage: dry_run_guard <cmd> [args…]
# ---------------------------------------------------------------------------
dry_run_guard() {
  if [[ "$DRY_RUN" == true ]]; then
    echo "[DRY-RUN] $*"
  else
    "$@"
  fi
}

# ---------------------------------------------------------------------------
# Conflict registry (in-memory array of "src|dst" tuples)
# ---------------------------------------------------------------------------
CONFLICT_REGISTRY=()

# ---------------------------------------------------------------------------
# Phase stub functions
# ---------------------------------------------------------------------------

phase1_copy_contracts() {
  # Idempotency guard: skip if contracts/ already exists
  if [[ -d "contracts" ]]; then
    log_action "SKIP" "part-2-contracts/" "contracts/" "already exists"
    return 0
  fi

  # Copy the contracts directory, preserving permissions
  dry_run_guard cp -rp part-2-contracts/ contracts

  # Log each copied file
  if [[ "$DRY_RUN" != true ]]; then
    while IFS= read -r -d '' file; do
      log_action "COPY" "${file/contracts\//part-2-contracts/}" "$file"
    done < <(find contracts -type f -print0)
  fi

  echo "[PHASE 1] contracts/ created from part-2-contracts/"
}

phase2_copy_frontend() {
  # Idempotency guard: skip if app/ already exists
  if [[ -d "app" ]]; then
    log_action "SKIP" "part-1-frontend/" "app/" "already exists"
    return 0
  fi

  # Copy the frontend directory, preserving permissions
  dry_run_guard cp -rp part-1-frontend/ app

  # Log each copied file
  if [[ "$DRY_RUN" != true ]]; then
    while IFS= read -r -d '' file; do
      log_action "COPY" "${file/app\//part-1-frontend/}" "$file"
    done < <(find app -type f -print0)
  fi

  echo "[PHASE 2] app/ created from part-1-frontend/"
}

phase3_merge_bridge() {
  echo "[PHASE 3] merge bridge into app/ — not yet implemented"
  log_action "SKIP" "part-3-bridge/" "app/" "phase3 stub"
}

phase4_rename_strings() {
  echo "[PHASE 4] rename BIP7LIP8DAP → BimBimCycle strings — not yet implemented"
  log_action "SKIP" "-" "-" "phase4 stub"
}

phase5_update_root_files() {
  echo "[PHASE 5] update root-level files — not yet implemented"
  log_action "SKIP" "-" "-" "phase5 stub"
}

phase6_verify() {
  echo "[PHASE 6] verify file completeness and content integrity — not yet implemented"
  log_action "SKIP" "-" "-" "phase6 stub"
}

phase7_delete_legacy() {
  echo "[PHASE 7] delete legacy part-* directories — not yet implemented"
  log_action "SKIP" "-" "-" "phase7 stub"
}

phase8_final_scan() {
  echo "[PHASE 8] final name scan — not yet implemented"
  log_action "SKIP" "-" "-" "phase8 stub"
}

# ---------------------------------------------------------------------------
# Self-test mode + main execution block
# (Skipped when CONSOLIDATE_SOURCE_ONLY=true so tests can source function
# definitions without side effects.)
# ---------------------------------------------------------------------------
if [[ "${CONSOLIDATE_SOURCE_ONLY:-false}" != "true" ]]; then

  if [[ "$SELF_TEST" == true ]]; then
    echo "Self-test mode not yet fully implemented"
    exit 0
  fi

  # -------------------------------------------------------------------------
  # Main execution block
  # -------------------------------------------------------------------------
  echo "=== Project Consolidation Migration ==="
  echo "DRY_RUN=${DRY_RUN}, CONFIRM_DELETE=${CONFIRM_DELETE}, LOG_FILE=${LOG_FILE}"
  echo ""

  : > "$LOG_FILE"   # truncate / create the log file

  phase1_copy_contracts
  phase2_copy_frontend
  phase3_merge_bridge
  phase4_rename_strings
  phase5_update_root_files
  phase6_verify
  phase7_delete_legacy
  phase8_final_scan

  echo ""
  echo "=== Migration complete. Log written to: ${LOG_FILE} ==="

fi
