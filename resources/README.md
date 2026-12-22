# Courses and references for the portfolio

This library links hardware and software projects to their technical references and the original assignments behind adapted examples. Source pages were researched on **2026-10-08**. Listings do not mean we have completed their labs or reproduced their results. Video titles and links were collected from publisher pages; videos have not all been watched, and every link inside their descriptions has not been checked.

Start with the [executed checks](../VERIFIED.md), the [ASIC interface specifications](../courses/university-asic/README.md) or the [eight walkthroughs](../README.md#reproduce-the-experiments).

For a university-first view, open the [CMU, Stanford, MIT, Berkeley, and DTU directory](universities.md). It identifies public course repositories, archived material, campus-only services, and promising starting exercises. Public GitHub material is labeled by provenance; instructor/course starters are distinguished from independently posted solutions.

## Choose a subject

| Track | Material | Example application | Prerequisites |
|---|---|---|---|
| RTL and verification | [Digital basics, simulation, formal](hardware.md#rtl-and-verification) | Counter/FIFO checks, including a deliberate failure | Binary arithmetic, clock/reset basics |
| ASIC implementation and processors | [University labs and physical-design tools](hardware.md#asic-implementation-and-processors) | GCD core, then accelerator, then processor | Basic RTL and passing simulation |
| FPGA | [Board and implementation references](hardware.md#fpga) | Counter or UART on an appropriate board | RTL; board needed for physical validation |
| Circuits and SPICE | [Circuits course and ngspice](hardware.md#circuits-and-spice) | RC transient compared with an analytical time constant | Circuit equations, model files |
| Spiking neurons and AER | [Neuron models and exercises](hardware.md#spiking-neurons-and-aer) | Python LIF trace compared with fixed-point RTL | Python, state updates, numerical representation |
| Systolic arrays and CIM | [Dataflow and modeling references](hardware.md#systolic-arrays-and-cim) | Small integer dot product, then a 2×2 array | Multiply/accumulate, signed arithmetic |
| GPU kernels and memory | [CUDA, GEMM, profiling](ml-systems.md#gpu-kernels-and-memory) | Correct tiled GEMM and a memory-access experiment | C/C++; CUDA GPU for execution |
| CPU parallelism | [MIT, CMU, Berkeley, OpenMP](ml-systems.md#cpu-parallelism) | Serial versus parallel reduction | C/C++, compiler, threads |
| Attention and inference | [Triton and TensorRT](ml-systems.md#attention-and-inference) | Attention correctness baseline or FP32 inference baseline | Python, tensors; compatible GPU for measurements |
| MCP and agent workflows | [Protocol, SDK, Inspector](tooling-and-systems.md#mcp-and-agent-workflows) | Inspect one EDA request and a known failure | Node/TypeScript or Python, client/server basics |
| Containers, CI, releases, Git | [Official environment and automation docs](tooling-and-systems.md#containers-ci-releases-and-git) | Repeat one hardware check locally and in CI | Shell, Git; container runtime |
| Rust systems | [Rust Book and Rustlings](tooling-and-systems.md#rust-systems) | Owned matrix buffer and checked dot product | Programming basics |
| Portfolio and teaching | [Web/docs references](tooling-and-systems.md#portfolio-and-teaching) | A project page with purpose, example, evidence | Markdown; HTML/CSS for website changes |

## Every catalog entry has a route

Names and current scope come from the parent [project catalog](https://github.com/zesun33/personal-projects/blob/main/projects.json). The links map related topics. External lab compatibility requires separate testing. Click the parent [project guide](https://github.com/zesun33/personal-projects/blob/main/PROJECT_GUIDE.md) for each project's own setup and docs.

| Catalog entry | Main route |
|---|---|
| `hw-agent-tooling` | MCP and agent workflows; portfolio and teaching |
| `eda-docker-images` | Containers, CI, releases, Git |
| `eda-devcontainer` | Containers, CI, releases, Git |
| `mcp-verilog` | RTL and verification |
| `hw-agent-skills` | MCP and agent workflows; RTL review |
| `hw-verification-suite` | Spiking neurons and AER; RTL verification |
| `mcp-cocotb` | RTL and verification |
| `mcp-yosys` | RTL synthesis; ASIC implementation |
| `mcp-rtl-review` | RTL and verification |
| `mcp-openroad` | ASIC implementation and processors |
| `mcp-gds` | ASIC implementation and layout inspection |
| `mcp-formal` | RTL and verification |
| `mcp-fpga` | FPGA |
| `mcp-spice` | Circuits and SPICE |
| `hw-agent-scaffold` | RTL and verification; MCP workflows |
| `gh-actions-for-hw` | Containers, CI, releases, Git |
| `kernel-forge` | GPU kernels and memory |
| `agentic-asic` | ASIC implementation and processors |
| `cuda-gemm-optimization` | [Five-kernel FP32 comparison](../lessons/05-gemm.md) |
| `cuda-memory-benchmark` | [Source stride and logical bandwidth](../lessons/08-next-experiments.md#3-replay-the-bandwidth-comparison) |
| `parallel-computing-lab` | [OpenMP synchronization and reduction checks](../lessons/08-next-experiments.md#2-check-openmp-synchronization) |
| `resnet-tensorrt-bench` | TensorRT inference benchmark proposal |
| `triton-flash-attention-lite` | Tiled attention benchmark proposal |
| `lif-spiking-core` | Spiking neurons and AER |
| `cim-bit-serial-pe` | [Signed INT4 models and monitors](../courses/university-asic/03-accelerators.md) |
| `neuro-cim-tile` | Compute-in-memory tile proposal |
| `tiny-tpu-systolic-array` | [Signed 2×2 forwarding model](../courses/university-asic/03-accelerators.md) |
| `hw-ml-tutorials` | [Hardware verification experiments and fault coverage](../VERIFIED.md) |
| `rust-systems-track` | [Quantized GEMM and LIF/AER design proposals](https://github.com/zesun33/personal-projects/tree/main/rust-systems-track) |

The personal website is an additional presentation project outside these 29 catalog entries; its reference route is portfolio and teaching.

## How we turn a reference into a lesson

1. Read the original problem and define our adaptation: arithmetic, interface, tools, target technology, and any omitted requirement.
2. Explain one concept and ask for a prediction before implementing or running it.
3. Write an independent reference result and a small correctness check. Include an intentional failure where useful.
4. Run the check, inspect its output/waveform/counterexample, and explain differences from the prediction.
5. Record source revision, dependencies, commands, inputs, results, and limitations using the [lesson template](../lessons/TEMPLATE.md) and [learning log](LEARNING_LOG.md).
6. Benchmark or implement physically only after correctness is established. Keep timing targets, precision, workload, and technology explicit when comparing results.

External course material retains its own license. Link to assignments and retain attribution; check source licenses before importing starter code or redistributing modifications. An independently written adaptation should say which requirements it preserves and changes.

## Reading labels and access limits

**Lab/exercise** means an external task to attempt. **Reference** means documentation, a book, or a paper. **Source** means an upstream code repository. **Video** is supplementary teaching. **Community** is a discussion or author experience, useful for discovering resources rather than establishing our results.

Archived courses can require obsolete tools. Campus services, graders, commercial licenses, GPUs, boards, PDKs, and SRAM libraries are separate prerequisites. Our tool mappings are proposed adaptations until a recorded run establishes compatibility. The local documentation checker checks local paths; it does not continuously verify external websites.

See [VERIFIED.md](../VERIFIED.md) for the existing executed examples and [VERSIONS.md](../VERSIONS.md) for their recorded dependencies. New university-lab experiments are not included there as completed work.
