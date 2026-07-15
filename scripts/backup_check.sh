#!/usr/bin/env bash
# Verifies that a backup file exists and is fresh (<24h old)
set -euo pipefail
BACKUP_FILE="${1:?usage: backup_check.sh <path>}"
if [[ ! -f "$BACKUP_FILE" ]]; then
  echo "MISSING: $BACKUP_FILE"
  exit 1
fi
AGE_HOURS=$(( ( $(date +%s) - $(stat -c %Y "$BACKUP_FILE") ) / 3600 ))
if (( AGE_HOURS > 24 )); then
  echo "STALE: $BACKUP_FILE is ${AGE_HOURS}h old"
  exit 1
fi
echo "OK: $BACKUP_FILE is ${AGE_HOURS}h old"
