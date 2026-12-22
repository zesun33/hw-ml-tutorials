#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
python3 scripts/check_docs.py
case "${1:-}" in
  --docs-only) exit 0 ;;
  --models)
    for lab in gcd rv32; do ./scripts/lab.sh "$lab" --models; done
    exit 0 ;;
  --course)
    for lab in gcd serial parallel array rv32; do ./scripts/lab.sh "$lab" --bench; done
    exit 0 ;;
  "") ;;
  *) echo "Usage: ./scripts/verify.sh [--docs-only|--models|--course]" >&2; exit 2 ;;
esac
for lab in gcd rv32; do ./scripts/lab.sh "$lab" --bench; done
./scripts/simulate.sh good
if ./scripts/simulate.sh broken > work/broken.log 2>&1; then
  echo 'FAIL: broken design unexpectedly passed' >&2; exit 1
fi
grep -q 'EVENT_COUNT_MISMATCH' work/broken.log
echo 'PASS: negative example fails at the expected functional assertion'
