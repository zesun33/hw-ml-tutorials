# 8. Turn an exercise or proposal into a real experiment

**Use case:** You see an interesting project but it is not implemented yet. **Result:** a first milestone with a precise input, expected output, check, and evidence boundary.

## 1. Choose according to what exists

| Project                                                                               | Current scope                                     | Good first task                                                                          |
| ------------------------------------------------------------------------------------- | ------------------------------------------------- | ---------------------------------------------------------------------------------------- |
| [parallel-computing-lab](https://github.com/zesun33/parallel-computing-lab)           | OpenMP exercises with commented parallel sections | Complete one parallel loop and check all output values                                   |
| [cuda-memory-benchmark](https://github.com/zesun33/cuda-memory-benchmark)             | CUDA bandwidth exercise containing TODOs          | Implement a copy and compare every element before timing                                 |
| [cim-bit-serial-pe](https://github.com/zesun33/cim-bit-serial-pe)                     | Architecture proposal                             | Specify signed arithmetic, precision, cycle sequence, and a reference multiply           |
| [neuro-cim-tile](https://github.com/zesun33/neuro-cim-tile)                           | Tile/interface proposal                           | Check digital accumulation first; device modeling requires separate assumptions/evidence |
| [tiny-tpu-systolic-array](https://github.com/zesun33/tiny-tpu-systolic-array)         | Systolic-array proposal                           | Trace a 2x2 integer multiplication before building RTL                                   |
| [resnet-tensorrt-bench](https://github.com/zesun33/resnet-tensorrt-bench)             | Roadmap                                           | Define the reference model, input preprocessing, dataset, and accuracy metric            |
| [triton-flash-attention-lite](https://github.com/zesun33/triton-flash-attention-lite) | Roadmap                                           | Define attention shapes, masking, dtype, and reference tolerances                        |

## 2. Make the CPU exercise useful

Clone `parallel-computing-lab`, read `openmp/01_hello_parallel.cpp`, and run:

```bash
make openmp
OMP_NUM_THREADS=1 ./bin/omp_01_hello_parallel
OMP_NUM_THREADS=4 ./bin/omp_01_hello_parallel
```

The initial parallel region is commented out. The unchanged exercise prints serial guidance; changing the environment does not complete it. Uncomment/complete the parallel region, rebuild, and compare thread IDs. Output order is nondeterministic; the exact ordering is not a correctness guarantee.

For a parallel loop, use input `[1, 2, 3, 4]` and write the serial expected values first. Verify every output for one and four threads before adding timers. Small inputs establish correctness; they do not necessarily demonstrate a performance gain.

## 3. Define a CUDA memory check

For a copy exercise, choose seeded input of 1,025 elements to exercise the partial last block. Define `destination[i] == source[i]` for all elements and check out-of-bounds handling. Add allocation/error checks and CUDA-event timing only after the copied data passes. Report actual bytes, timing scope, device, and compiler. Coalescing ratios and peak-bandwidth percentages are outcomes to measure, not promised results.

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

Keep private learning solutions out of the public Rust basics track. Public architecture discussions and independent tutorial examples can be shared without exposing those private drills. Use [the portfolio guide](https://github.com/zesun33/personal-projects/blob/main/PROJECT_GUIDE.md) to check scope before planning an installation.
