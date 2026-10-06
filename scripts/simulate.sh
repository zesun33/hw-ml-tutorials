#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mode="${1:-good}"
case "$mode" in
  good) source_file=event_counter.v ;;
  broken) source_file=broken_counter.v ;;
  *) echo 'Usage: scripts/simulate.sh [good|broken]' >&2; exit 2 ;;
esac
runtime="${CONTAINER_RUNTIME:-podman}"
image="${VERILOG_IMAGE:-ghcr.io/zesun33/verilog:v0.2.0}"
mkdir -p work
args=(run --rm)
if [ "$runtime" = podman ]; then args+=(--storage-opt overlay.ignore_chown_errors=true); fi
"$runtime" "${args[@]}" -v "$PWD:/workspace:Z" -w /workspace "$image" \
  bash -c 'set -e; iverilog -g2012 -s event_counter_tb -o work/event-counter.vvp "$1" examples/event-counter/tb/event_counter_tb.v; cd work; vvp event-counter.vvp' \
  bash "examples/event-counter/rtl/$source_file"
