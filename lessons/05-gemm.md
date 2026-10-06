# 5. Compare GPU matrix multiplication without inventing a speedup

**Use case:** Matrix multiplication is a core ML workload, and you want to see when tiling helps. **Result:** validated naive, tiled-16, tiled-32, and cuBLAS FP32 results on identical inputs, with measurement conditions recorded.

## 1. Clone the benchmark into your working directory

From the tutorial root:

```bash
mkdir -p work
git clone https://github.com/zesun33/cuda-gemm-optimization.git work/cuda-gemm
cd work/cuda-gemm
git rev-parse HEAD
```

Record the revision you ran. [VERSIONS.md](../VERSIONS.md) contains the tested revision. Read upstream `BENCHMARKS.md` for tolerance, CPU reference checks, and timing scope.

## 2. Choose the appropriate route

**GPU route:** You need an NVIDIA CUDA GPU, driver, `nvcc`, and cuBLAS. **Recorded-data route:** skip to step 6 to explore a historical run without a GPU. A recorded chart is not a measurement of your machine.

```bash
nvidia-smi
nvcc --version
```

Choose a device you are allowed to use. If you expose host GPU 4 with `CUDA_VISIBLE_DEVICES=4`, CUDA renumbers it as visible device 0. Choose the architecture for your GPU, not blindly the example's RTX A5000 `sm_86`.

## 3. Build and validate first

```bash
make build/02_gemm_comparison ARCH=sm_86
CUDA_VISIBLE_DEVICES=0 CUDA_ARCH=sm_86 ./scripts/verify.sh
```

Change both architecture values for your device. The suite exercises scalar, rectangular, non-tile-aligned, and square shapes and invalid arguments. Every implementation must be valid; the CPU check anchors the cuBLAS reference. A missing GPU is not a successful skipped benchmark.

## 4. Try three concrete shapes

```bash
mkdir -p results/my-tutorial
CUDA_VISIBLE_DEVICES=0 ./build/02_gemm_comparison 17 31 23 20 5 > results/my-tutorial/odd.json
CUDA_VISIBLE_DEVICES=0 ./build/02_gemm_comparison 128 128 128 20 5 > results/my-tutorial/small.json
CUDA_VISIBLE_DEVICES=0 ./build/02_gemm_comparison 256 256 256 20 5 > results/my-tutorial/medium.json
```

Arguments are `M N K iterations warmup`. The odd shape tests edge tiles; the small shape may be dominated by launch overhead. Inspect each JSON object's `results`: all four `valid` flags must be true. Compare medians within a shape and math mode, rather than comparing different workloads.

## 5. Create a report with provenance

```bash
python3 -m venv .venv
. .venv/bin/activate
python3 -m pip install -r requirements-plots.txt
CUDA_VISIBLE_DEVICES=0 python3 scripts/benchmark.py --iterations 20 --warmup 5 --sizes 128x128x128 256x256x256 --out results/my-tutorial-report
```

The report saves raw data, source/binary hashes, Git state, GPU snapshot, and charts. Timing uses CUDA events; allocation, host transfer, and CPU validation are outside the interval. It is kernel time, not full-request latency. The comparison explicitly disables TF32/Tensor Core math in cuBLAS; it is not its fastest mixed-precision configuration.

## 6. Explore the recorded run without a GPU

Install the plotting requirements as above, then:

```bash
python3 scripts/benchmark.py --from-json results/2026-10-03-rtx-a5000/results.json --out results/replotted-tutorial
```

No kernels run in this mode. Read the recorded metadata and label the plots “recorded RTX A5000 run, 2026-10-03.” The original measurement is a comparison example, not a universal latency or speedup promise.

## 7. Answer a practical engineering question

Which implementation would you choose for the tested shape and numerical mode? Does the answer change with shape? Record correctness, median, spread, hardware, toolchain, and timing scope before answering. A production choice also needs end-to-end profiling, representative inputs, and the application's precision requirements.

## Troubleshooting

`unsupported gpu architecture` means the architecture/compiler combination needs checking. Out-of-memory errors require smaller shapes and checking other workloads. A validation failure must be resolved before timing is useful. If plots look unchanged after a source edit, confirm you rebuilt the executable and saved a new raw-data run.
