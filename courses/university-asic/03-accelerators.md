# 03 — Signed dot products and a systolic extension

[Course path](README.md) · [Monitor and workflow](02-run-the-bench.md) · [Processor](04-rv32.md)

Use sibling checkouts of [cim-bit-serial-pe](https://github.com/zesun33/cim-bit-serial-pe) and [tiny-tpu-systolic-array](https://github.com/zesun33/tiny-tpu-systolic-array). For other layouts set `CIM_DIR` and `ARRAY_DIR` to the respective absolute paths. Each project's `ARCHITECTURE.md` specifies its arithmetic and port packing. Run the commands below from the tutorial root.

## First compare arithmetic

Predict the maximum result of eight signed INT4 products, then the contribution of the sign plane for activation −3 and weight −8. Draw the capture edge and decide when newly loaded weights are used.

```bash
./scripts/lab.sh serial --models
./scripts/lab.sh serial --bench
./scripts/lab.sh parallel --bench
```

The independent dot product and per-plane models run against the same vectors. Both designs accept a packed request with eight activations, eight weight values and a weight-load bit. A low load bit must reuse the prior weights even if the bus changes. Start with a register bank. The four-edge serial and one-edge parallel designs share the [single outstanding handshake](02-run-the-bench.md).

Write the serial RTL in `cim-bit-serial-pe/rtl/dot_serial.sv`, then the parallel comparator in `rtl/dot_parallel.sv`. Remove each pending marker as you implement it. Keep first attempts manual.

```bash
./scripts/lab.sh serial --rtl
./scripts/lab.sh parallel --rtl
```

Check both endpoints of the result range and a stalled transaction before comparing area, delay or throughput. Use the same accepted input sequence and consumer readiness policy. Record identical constraints and compare both latency at the sink and cycles to a visible result. A true SRAM extension needs a specified read latency, read/write conflict semantics, a matching functional model and compatible timing and layout views. Document these before claiming memory integration.

## Then move the operands

Predict which PE finishes last for a signed 2×2 product. Sketch a six-column table with t, each of the four PE accumulators and result validity. Run the explicit forwarding model and check against the independent matrix product.

```bash
python3 -B ../tiny-tpu-systolic-array/tests/model.py --trace
./scripts/lab.sh array --models
./scripts/lab.sh array --bench
./scripts/lab.sh array --rtl
```

The final command requires your implementation in `tiny-tpu-systolic-array/rtl/array_2x2.sv`. Confirm the input skew and last drain edge in your waveform, then remove one delay in a copy to show that a wrong schedule is observable. The 4×4 and 8×8 progression currently runs in Python. Make the interface and testbench parameterized before larger RTL comparisons.

Each project saves a separate `work/<lab>/manual/` run directory. After your attempt use `--rtl path/to/alternate.sv agent` to compare a separately reviewed variant. Report results only for the sizes, dataflow and memory actually exercised.
