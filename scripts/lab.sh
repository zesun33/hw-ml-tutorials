#!/usr/bin/env bash
# Use a throwaway directory so the simulator only needs the requested fixture.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
course="$root/courses/university-asic"
lab="${1:-}"
mode="${2:---models}"
track="${4:-manual}"
bench=contract_tb
args=()
case "$lab" in
  gcd) project="$root"; model="$course/gcd/model.py"; source="$course/gcd/gcd_core.sv" ;;
  rv32) project="$root"; model="$course/rv32/model.py"; source="$course/rv32/rv32_core.sv"
        bench=retirement_tb ;;
  serial|parallel)
    project="${CIM_DIR:-$root/../cim-bit-serial-pe}"
    model="$project/tests/model.py"; source="$project/rtl/dot_$lab.sv"
    args=(--variant "$lab") ;;
  array)
    project="${ARRAY_DIR:-$root/../tiny-tpu-systolic-array}"
    model="$project/tests/model.py"; source="$project/rtl/array_2x2.sv" ;;
  *) echo "Expected gcd, serial, parallel, array or rv32" >&2; exit 2 ;;
esac
if [[ ! -f "$model" ]]; then
  echo "Missing $model. Install the companion repository or set CIM_DIR / ARRAY_DIR." >&2
  exit 2
fi
if [[ "$mode" = --models && $# -le 2 ]]; then
  exec python3 -B "$model" "${args[@]}"
fi
if [[ "$mode" = --rtl && $# -le 4 && ( "$track" = manual || "$track" = agent ) ]]; then
  source="${3:-$source}"
  [[ -f "$source" ]] || { echo "Missing RTL source $source" >&2; exit 2; }
elif [[ "$mode" != --bench || $# -gt 2 ]]; then
  echo "Use --models, --bench or --rtl [source.sv [manual|agent]]" >&2
  exit 2
fi

stage="$(mktemp -d)"
trap 'rm -rf -- "$stage"' EXIT
python3 -B "$model" "${args[@]}" --vectors "$stage/vectors.txt"
if [[ "$lab" = rv32 ]]; then
  cp "$course/rv32/retirement_tb.sv" "$course/rv32/sum.hex" "$stage/"
else
  cp "$course/contract_tb.sv" "$stage/"
fi
cp "$course/run-bench.sh" "$stage/"
if [[ "$mode" = --rtl ]]; then
  cp "$source" "$stage/student.sv"
  mkdir -p "$project/work/$lab/$track"
  evidence="$(mktemp -d "$project/work/$lab/$track/run-XXXXXXXX")"
  echo "Log and available waveform will be saved to $evidence"
  cp "$stage/student.sv" "$stage/vectors.txt" "$evidence/"
fi

simulate() {
  local runtime="${CONTAINER_RUNTIME:-podman}"
  local image="${VERILOG_IMAGE:-ghcr.io/zesun33/verilog:v0.2.0}"
  if [[ "$runtime" = local ]]; then
    (cd "$stage" && bash run-bench.sh "$lab" "$mode" "$bench")
  else
    "$runtime" run --rm --network=none -v "$stage:/work:Z" -w /work "$image" \
      bash run-bench.sh "$lab" "$mode" "$bench"
  fi
}
if [[ "$mode" = --rtl ]]; then
  status=0
  simulate 2>&1 | tee "$evidence/simulation.log" || status=$?
  if [[ -f "$stage/wave.vcd" ]]; then cp "$stage/wave.vcd" "$evidence/"; fi
  exit "$status"
fi
simulate
