#!/usr/bin/env bash
# Called inside the isolated simulation directory by scripts/lab.sh.
set -euo pipefail
lab="$1"
mode="$2"
bench="$3"
total="$(wc -l < vectors.txt)"
total=$((total + 0))
kind="${bench%_tb}"
compile=(iverilog -g2012 -Wall -s "$bench" -o sim.vvp "-D${lab^^}" "$bench.sv")
check_pass() {
  timeout 30s vvp sim.vvp "+total=$total" "$@" | tee run.log
  grep -q "^PASS $kind completed=$total " run.log || {
    echo "Simulation ended without checking every transaction" >&2; exit 1;
  }
}

if [[ "$mode" = --rtl ]]; then
  echo "Testing student RTL for $lab"
  "${compile[@]}" student.sv 2>&1 | tee compile.log
  if grep -Eq 'Port .* expects .* bits' compile.log; then
    echo "Port width mismatch" >&2; exit 1
  fi
  check_pass +trace
  exit
fi
echo "Testing $lab monitor with file replay. No student RTL runs in this mode."
# Defines must precede the source on all supported Icarus versions.
iverilog -g2012 -Wall -DREPLAY -s "$bench" -o sim.vvp "$bench.sv"
check_pass
if [[ "$lab" = gcd ]]; then
  echo "Rechecking the GCD monitor at the inclusive upper latency bound"
  check_pass +upper
fi
if [[ "$lab" = rv32 ]]; then
  expected=(BAD_PC BAD_RD BAD_WRITE BAD_ADDRESS NO_RETIRE BAD_STORE GHOST_MEMORY)
else
  expected=(BAD_RESULT HOLD_VIOLATION LATE_RESPONSE OVERLAP GHOST_RESPONSE GHOST_RESPONSE EARLY_RESPONSE)
fi
for i in "${!expected[@]}"; do
  status=0
  timeout 30s vvp sim.vvp "+total=$total" "+fault=$((i + 1))" > negative.log 2>&1 || status=$?
  if [[ "$status" != 1 ]] || ! grep -q " ${expected[$i]}" negative.log; then
    cat negative.log >&2
    echo "Expected fault $((i + 1)) to trip ${expected[$i]}, got status $status" >&2
    exit 1
  fi
  echo "Detected fault $((i + 1)) at ${expected[$i]}"
done
