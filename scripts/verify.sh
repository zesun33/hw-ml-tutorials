#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
python3 scripts/check_docs.py
if [ "${1:-}" = --docs-only ]; then exit 0; fi
./scripts/simulate.sh good
if ./scripts/simulate.sh broken > work/broken.log 2>&1; then
  echo 'FAIL: broken design unexpectedly passed' >&2; exit 1
fi
grep -q 'EVENT_COUNT_MISMATCH' work/broken.log
echo 'PASS: negative example fails at the expected functional assertion'
