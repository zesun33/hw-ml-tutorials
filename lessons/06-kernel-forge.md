# 6. Generate a CUDA kernel and inspect its performance

**Use case:** Start from a checked template, then reason about whether computation or data movement limits it. **Result:** device discovery, a generated vector-add kernel, and a report that separates measured latency from modeled limits.

## 1. Clone and discover the environment

From the tutorial root:

```bash
mkdir -p work
git clone https://github.com/zesun33/kernel-forge.git work/kernel-forge
cd work/kernel-forge
./bin/forge doctor --json
```

The checkout CLI needs Python 3.9+; benchmarking needs a CUDA GPU and `nvcc`. The doctor can report an absent GPU, but that does not mean a subsequent benchmark can execute. Device IDs are CUDA-visible ordinals. Save the doctor result and your Git revision with the reports.

## 2. Create a vector-add example

```bash
mkdir -p ../forge-results
./bin/forge doctor --json > ../forge-results/doctor.json
./bin/forge init vector_add --out ../vector-add
./bin/forge bench ../vector-add/vector_add_kernel.cu --params 1048576 --iters 20 --json > ../forge-results/vector-add.json
```

The operation is elementwise `C[i] = A[i] + B[i]`. Inspect `valid`, `params`, `latencies_ms`, and `p50_ms`; correctness must pass before interpreting timing.

## 3. Inspect the Roofline report

```bash
./bin/forge profile ../vector-add/vector_add_kernel.cu --params 1048576 --iters 20 --json > ../forge-results/vector-add-profile.json
```

Vector addition does little arithmetic for the bytes it reads and writes. The report models arithmetic intensity and compares against reference device ceilings. These estimates are not measured DRAM counters. For an unknown GPU, fallback peak estimates make the ceiling illustrative; check the device data before claiming a bandwidth percentage.

## 4. Compare two matrix templates

```bash
./bin/forge init matmul_naive --out ../matmul-naive
./bin/forge init matmul_tiled --out ../matmul-tiled
./bin/forge bench ../matmul-naive/matmul_naive_kernel.cu --params 128 128 128 --iters 20 --json > ../forge-results/matmul-naive.json
./bin/forge bench ../matmul-tiled/matmul_tiled_kernel.cu --params 128 128 128 --iters 20 --json > ../forge-results/matmul-tiled.json
```

Use identical shape, device, and iteration count. These template measurements are a learning comparison. [Lesson 5](05-gemm.md) provides the independent CPU and cuBLAS-backed checks for a stronger GEMM study.

## 5. Select a device correctly

```bash
# Expose host GPU 4 as CUDA-visible device 0, if that GPU is allocated to you.
CUDA_VISIBLE_DEVICES=4 ./bin/forge doctor --device 0 --json
```

Do not copy this host index on a single-GPU laptop. `--device 1` requires at least two visible devices. A deliberately invalid device should produce a diagnostic; do not silently time a different GPU.

## Exercises and limits

Compare 65,536 and 1,048,576 vector elements; examine overhead at the smaller shape. Add a third matrix shape and repeat. Keep the original template as a baseline before editing. The current project provides CUDA templates; a future Triton implementation is not part of this workflow. A modeled bottleneck suggests an experiment; it does not guarantee a speedup.
