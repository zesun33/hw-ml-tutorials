# 8. Extend a benchmark or validate a proposed design

Start with a reproducible result or an explicit interface contract. Identify one change, predict its effect and choose a check that could disprove the prediction.

## 1. Choose a starting point

| Project | Available work | Next experiment |
|---|---|---|
| [OpenMP](https://github.com/zesun33/parallel-computing-lab) | Checked dependent loops and reductions | Change the scheduling policy and compare with the serial result |
| [CUDA memory bandwidth](https://github.com/zesun33/cuda-memory-benchmark) | 480 timings for 32 checked configurations | Compare source strides at fixed length and block size |
| [Signed INT4](https://github.com/zesun33/cim-bit-serial-pe) | Parallel and bit-serial models with interface checks | Predict the sign-plane contribution and implement the serial datapath |
| [Compute-in-memory tile](https://github.com/zesun33/neuro-cim-tile) | Tile and interface proposal | Check digital accumulation before adding device assumptions |
| [Systolic array](https://github.com/zesun33/tiny-tpu-systolic-array) | Direct and forwarding models with a 2×2 testbench | Trace the last active processing element, then implement the 2×2 datapath |
| [TensorRT inference](https://github.com/zesun33/resnet-tensorrt-bench) | Precision comparison proposal | Establish a reference model, preprocessing, dataset and accuracy metric |
| [Tiled attention](https://github.com/zesun33/triton-flash-attention-lite) | Online softmax specification | Set input shapes, masking, precision and reference tolerances |

## 2. Check OpenMP synchronization

From the `parallel-computing-lab` checkout, build the programs and compare one and four threads.

```bash
make openmp
for count in 1 4; do
    OMP_NUM_THREADS=$count ./bin/omp_01_hello_parallel
    OMP_NUM_THREADS=$count ./bin/omp_02_parallel_for
done
./bin/omp_03_reduction
```

The first program checks the number of participating threads. The printed order can vary. In the second program each output depends on two neighboring values, so the producer loop must finish before the consumer loop reads them. The program checks all 1,000,003 outputs.

The third program compares an OpenMP reduction and a sum with an explicit barrier against the serial result. Both methods produced **14,996,580** with one, two and four threads. To study performance, time the same input under different schedules and report the serial and single-thread OpenMP baselines separately.

## 3. Replay the bandwidth comparison

The CUDA kernel copies `source[i * stride]` into `destination[i]` and checks every output and a guard region before reporting timings. From the `cuda-memory-benchmark` checkout, use Python to reproduce the recorded medians without a GPU.

```bash
python3 - <<'PYTHON'
import csv
from statistics import median

with open("results/2026-12-22-rtx-a5000/bandwidth.csv", newline="") as data:
    rows = [row for row in csv.DictReader(data)
            if row["elements"] == "4194307" and row["threads"] == "256"]
for stride in ("1", "2", "4", "8"):
    rates = [float(row["logical_GB_s"]) for row in rows if row["read_stride"] == stride]
    assert len(rates) == 15
    print(stride, round(median(rates), 2))
PYTHON
```

The medians drop from **591.48 to 138.55 GB/s** between strides 1 and 8. The numerator counts one four-byte read and one four-byte write per element. Use hardware counters to determine how cache behavior and physical memory traffic change.

## 4. Work through a systolic reference by hand

Use `A=[[1,2],[3,4]]`, `B=[[5,6],[7,8]]`; expected `C=[[19,22],[43,50]]`. Draw which operand enters each processing element at each cycle. Decide accumulation width and overflow semantics before writing RTL. A diagram is a proposal; a self-checking simulation against the reference is implementation evidence.

## 5. Keep a small experiment record

```text
Question: Does this implementation produce the intended result?
Input and expected output:
Source revision and local edits:
Runtime/tool versions:
Exact command:
Actual output and exit status:
Correctness verdict:
Timing scope, if measured:
Limitations and next task:
```

Use [the portfolio guide](https://github.com/zesun33/personal-projects/blob/main/PROJECT_GUIDE.md) to find the source, validation steps and open work for each project.
