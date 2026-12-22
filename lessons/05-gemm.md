# 5. Measure when register tiling improves matrix multiplication

Compare naive, shared-memory tiled (16×16 and 32×32), register-tiled and cuBLAS FP32 matrix multiplication on identical inputs. Check each result before comparing throughput across shapes.

## 1. Clone the benchmark into your working directory

Run these commands from the repository root.

```bash
mkdir -p work
git clone https://github.com/zesun33/cuda-gemm-optimization.git work/cuda-gemm
cd work/cuda-gemm
git rev-parse HEAD
```

Record the revision you ran. The [five-kernel results](https://github.com/zesun33/cuda-gemm-optimization/blob/main/results/2026-12-22-rtx-a5000/README.md) include register tiling. [VERSIONS.md](../VERSIONS.md) records the earlier four-kernel run. Read upstream `BENCHMARKS.md` for tolerance, CPU reference checks, and timing scope.

## 2. Choose the appropriate route

For CPU-only replay, skip to step 6. Fresh measurements require an NVIDIA GPU, a CUDA driver, `nvcc` and cuBLAS.

```bash
nvidia-smi
nvcc --version
```

Preserve the device mask assigned by your scheduler. If you select an allocated GPU manually, set `CUDA_VISIBLE_DEVICES` once before running the benchmark. The first selected GPU becomes visible device 0. The example uses `sm_86` for the RTX A5000.

## 3. Build and validate first

```bash
make build/02_gemm_comparison ARCH=sm_86
CUDA_ARCH=sm_86 ./scripts/verify.sh
```

Set both architecture values for your GPU. The suite checks scalar, rectangular, non-tile-aligned and square shapes, as well as invalid arguments. A CPU calculation checks the cuBLAS reference.

## 4. Try three concrete shapes

```bash
mkdir -p results/my-tutorial
./build/02_gemm_comparison 17 31 23 20 5 > results/my-tutorial/odd.json
./build/02_gemm_comparison 128 128 128 20 5 > results/my-tutorial/small.json
./build/02_gemm_comparison 256 256 256 20 5 > results/my-tutorial/medium.json
```

Arguments are `M N K iterations warmup`. The odd shape tests edge tiles. Launch overhead may dominate the small shape. Check that every entry in the JSON `results` array has `valid` set to true. Compare all five medians at the same shape and math mode.

## 5. Create a report with provenance

```bash
python3 -m venv .venv
. .venv/bin/activate
python3 -m pip install -r requirements-plots.txt
python3 scripts/benchmark.py --iterations 20 --warmup 5 --sizes 128x128x128 256x256x256 --out results/my-tutorial-report
```

The report saves raw data, source and binary hashes, Git state, a GPU snapshot and charts. CUDA events time the kernels, excluding allocation, host transfers and CPU validation. The comparison disables TF32 in cuBLAS to preserve strict FP32 arithmetic.

## 6. Explore the recorded run without a GPU

Install the plotting dependencies from step 5, then run the following command.

```bash
python3 scripts/benchmark.py --from-json results/2026-12-22-rtx-a5000/results.json --out results/replotted-tutorial
```

This replays the recorded RTX A5000 run from 2026-12-22 on the CPU. At 1024³ the register-tiled kernel reached 8.10 TFLOP/s, 4.77× the naive throughput. At 128³ it reached 315 GFLOP/s while the naive kernel reached 512 GFLOP/s. Compare the number of blocks available at each size before interpreting the difference.

## 7. Answer a practical engineering question

Which implementation would you choose for the tested shape and numerical mode? Does the answer change with shape? Record correctness, median, spread, hardware, toolchain, and timing scope before answering. A production choice also needs end-to-end profiling, representative inputs, and the application's precision requirements.

## Troubleshooting

`unsupported gpu architecture` means the architecture/compiler combination needs checking. Out-of-memory errors require smaller shapes and checking other workloads. A validation failure must be resolved before timing is useful. If plots look unchanged after a source edit, confirm you rebuilt the executable and saved a new raw-data run.
