# GPU, CPU, attention, and inference resources

[Library index](README.md) · [Hardware references](hardware.md) · [Learning log](LEARNING_LOG.md)

Source review date: **2026-10-08**. Exercises below are proposed extensions unless an existing local lesson is linked. Match the documentation to installed software and record actual hardware before interpreting measurements.

See the [university directory](universities.md) for additional public CMU Deep Learning Systems repositories, Stanford CS149 starters, MIT OCW material, and ML foundations.

## GPU kernels and memory

Projects: `cuda-gemm-optimization`, `cuda-memory-benchmark`, and `kernel-forge`.

| Resource | Type | Purpose and first use |
|---|---|---|
| [NVIDIA CUDA Programming Guide](https://docs.nvidia.com/cuda/cuda-programming-guide/index.html) | Reference | Thread/block execution, synchronization, memory, and kernel interfaces. Start with a small correct kernel. |
| [CUDA Best Practices Guide](https://docs.nvidia.com/cuda/cuda-c-best-practices-guide/index.html) | Reference | Coalescing, shared-memory reuse, bandwidth, and measurement. Predict an access-pattern change before timing it. |
| [NVIDIA CUDA samples](https://github.com/NVIDIA/cuda-samples) | Source/examples | Upstream examples to inspect or adapt; pin a revision compatible with the installed toolkit. |
| [NVIDIA Nsight Compute profiling guide](https://docs.nvidia.com/nsight-compute/ProfilingGuide/index.html) | Reference | Interpret counters and profiling limitations; compare them with an explicit data-movement/operation model. |
| [CMU 15-418/618 Fall 2024 assignments](https://www.cs.cmu.edu/afs/cs/academic/class/15418-f24/www/assignments.html) | University assignments | Parallel-computing, CUDA, OpenMP routing, and MPI routing tasks. Handout/source access can depend on course infrastructure. |
| [CMU 15-418 Spring 2012 archive](https://www.cs.cmu.edu/afs/cs/academic/class/15418-s12/www/) | Archived course | Additional public material, including a parallel CUDA renderer assignment; old tool assumptions need review. |
| [Triton matrix-multiplication tutorial](https://triton-lang.org/main/getting-started/tutorials/03-matrix-multiplication.html) | Tutorial | A second route to tiling and kernel scheduling. Keep precision and workloads matched when comparing to our FP32 CUDA work. |
| [Stanford CS149 CUDA introduction](https://github.com/stanford-cs149/intro_to_cuda) | Course source/tutorial | Public CUDA programming/debugging introduction; a small candidate before a larger assignment. |
| [Stanford CS149 CUDA renderer](https://github.com/stanford-cs149/asst3) | Course assignment/source | SAXPY warm-up, scan, and rendering exercises; use local hardware as a documented adaptation of its AWS setup. |

**Sequence:** [our GEMM lesson](../lessons/05-gemm.md) → [kernel-forge lesson](../lessons/06-kernel-forge.md) → memory-access exercise → optional external course task. For memory, compare contiguous and strided accesses while checking equal results and accounting for bytes moved. For GEMM, establish correctness against a reference, then compare naive/tiled/library execution under matching shape and precision.

**Outputs:** correctness tolerances, shape/precision, GPU/software versions, warm-up and timed-run details, repeated samples, latency/throughput, and justified interpretation. The [RTX A5000 copy benchmark](https://github.com/zesun33/cuda-memory-benchmark/blob/main/results/2026-12-22-rtx-a5000/README.md) records 480 timing samples across 32 configurations. It reports logical bandwidth. Physical memory traffic requires hardware counters.

## CPU parallelism

The [OpenMP checks](../lessons/08-next-experiments.md#2-check-openmp-synchronization) compare dependent loops and reductions with serial results. The proposed Rust GEMM project could use the same comparison method.

| Resource | Type | Purpose and adaptation |
|---|---|---|
| [MIT 6.172 projects, Fall 2018](https://ocw.mit.edu/courses/6-172-performance-engineering-of-software-systems-fall-2018/pages/projects/) | Course/projects | Public performance-engineering handouts and starter archives. Use a small task first; its original Cilk-based setup differs from our OpenMP exercises. |
| [MIT 6.172 resource download page](https://ocw.mit.edu/courses/6-172-performance-engineering-of-software-systems-fall-2018/download) | Reference/videos/source hub | Lectures, timing/profiling material, homework, and project files in one place. |
| [Berkeley CS267 Spring 2025 HW1](https://sites.google.com/lbl.gov/cs267-spr2025/hw-1) | Assignment | Optimized matrix multiplication; original environment uses Perlmutter. Adapt to local CPU hardware and report that difference. |
| [Berkeley CS267 HW1 starter](https://github.com/Berkeley-CS267/HW1) | Source | Inspect the harness and correctness checks before importing or porting any code. |
| [OpenMP tutorials and articles](https://www.openmp.org/resources/tutorials-articles/) | Official reference hub | Work sharing, reductions, tasking, and synchronization. |
| [CMU 15-418/618 assignments](https://www.cs.cmu.edu/afs/cs/academic/class/15418-f24/www/assignments.html) | Assignments | OpenMP routing is a larger follow-on problem once basic parallel execution is understood. |
| [CMU Fall 2026 assignment 1 starter](https://github.com/cmu15418f26/asst1) | Course starter | Public repository linked from the current course handout; source reachability was verified with `git ls-remote`. Programs use threads/SIMD/ISPC rather than assuming everything is OpenMP. |
| [Stanford CS149 CPU assignment](https://github.com/stanford-cs149/asst1) | Course starter | Parallelism and performance analysis; some subproblems need ISPC or campus data. |
| [Stanford CS149 task execution library](https://github.com/stanford-cs149/asst2) | Course starter | Thread pools, synchronization, and task dependencies; larger than a first reduction exercise. |

**First exercise:** complete one serial sum and an OpenMP reduction over identical inputs. Predict the result, then compare it; only afterward measure speed across sizes and thread counts. Explain startup overhead, work imbalance, and numerical differences. A one-thread OpenMP baseline and a plain serial baseline need separate labels.

## Attention and inference

Projects: `triton-flash-attention-lite` and `resnet-tensorrt-bench`. Both are currently roadmap projects. These resources define possible implementation work, not existing benchmark results.

| Resource | Type | Purpose and first use |
|---|---|---|
| [Triton tutorial gallery](https://triton-lang.org/main/getting-started/tutorials/) | Tutorials | Follow simpler operations before attention: vector addition, softmax, and matrix multiplication. |
| [Triton fused-attention tutorial](https://triton-lang.org/main/getting-started/tutorials/06-fused-attention.html) | Tutorial | Inspect the implementation and tests; it describes a FlashAttention v2 implementation. Start with a restricted, explicitly defined forward case. |
| [Fused-attention source](https://github.com/triton-lang/triton/blob/main/python/tutorials/06-fused-attention.py) | Source | Runnable upstream example with its own dependencies; retain attribution and pin a revision. |
| [Original FlashAttention paper](https://arxiv.org/abs/2205.14135) | Research reference | IO-aware exact attention and the role of tiling. It is distinct from later algorithm versions. |
| [TensorRT quickstart](https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/quick-start-guide.html) | Tutorial/reference | Engine building and inference workflow; version and GPU compatibility must be checked. |
| [TensorRT documentation](https://docs.nvidia.com/deeplearning/tensorrt/latest/) | Reference | Installation, APIs, support information, and measurement guidance. |
| [NVIDIA TensorRT sample directory](https://github.com/NVIDIA/TensorRT/blob/main/samples/README.md) | Source/examples | Find a minimal supported sample before adapting to ResNet. |
| [CMU Deep Learning Systems assignments](https://dlsyscourse.org/assignments/) | Course/exercises | Public notebooks and course repositories for implementing ML systems. Current public HW0–2 and lecture repositories are linked in the [university directory](universities.md#cmu). |
| [Stanford CS231n assignments, Spring 2025](https://cs231n.stanford.edu/2025/assignments.html) | Course assignments | Numerical/model foundations for inference and attention studies. Course grading and some videos require campus access. |

**Attention first exercise:** compare a tiny `softmax(QKᵀ/√d)V` reference with the selected implementation. Specify shapes, mask, dtype, tolerance, and supported cases. Add awkward dimensions and numerical-stability cases before measuring larger workloads.

**Inference first exercise:** freeze a model, preprocessing, and representative inputs; establish a framework FP32 correctness baseline. Compare engine outputs before measuring batch-specific latency. Precision conversion requires separate output-error/accuracy evaluation; faster inference alone does not show preserved model quality.

## Community discovery

| Resource | Type/status | Use |
|---|---|---|
| [Reddit discussion of MIT 6.172](https://www.reddit.com/r/learnprogramming/comments/16qp9x6/) | Community/search discovery | Learning experience; use MIT's official assignments above for requirements. |
| [Reddit discussion of CUDA/parallel courses](https://www.reddit.com/r/cmu/comments/18r70sz/) | Community/search discovery; direct refetch unavailable | A discovery pointer, with the official CMU pages as the usable references. |

Neither thread establishes benchmark methodology or compatibility with our environment.
