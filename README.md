# Hardware and ML tutorials

<!-- BEGIN GENERATED PROJECT GUIDE -->

## Purpose and first steps

Learn hardware design through manual and MCP-assisted experiments.

**Who it is for:** Learners and engineers who want concrete examples connecting the portfolio tools.

**First task:** Predict the subtract sequence for GCD(48,18), then run the GCD model.

**What to expect:** GCD, signed dot-product, systolic array and educational RV32I exercises with separate manual and agent runs.

**Current scope:** The course provides models, self-checking benches, mutation tests and starter interfaces. Learners supply the RTL first.

**Start here:** [University ASIC course](courses/university-asic/README.md).

**Related projects:** [hw-agent-scaffold](https://github.com/zesun33/hw-agent-scaffold), [mcp-rtl-review](https://github.com/zesun33/mcp-rtl-review), [cuda-gemm-optimization](https://github.com/zesun33/cuda-gemm-optimization), [kernel-forge](https://github.com/zesun33/kernel-forge), [lif-spiking-core](https://github.com/zesun33/lif-spiking-core).

[Choose another project](https://github.com/zesun33/personal-projects/blob/main/GETTING_STARTED.md).
<!-- END GENERATED PROJECT GUIDE -->

For new setups, use Python 3.12 and Node.js 22. The reference models run on Python 3.9+. The MCP exercises need Node.js 20+ and npm. The Verilog simulator runs separately.

Build small, inspectable results with the [zesun33 portfolio](https://github.com/zesun33/personal-projects). This is a separate learning project: the tool repositories keep their own code, releases, and Git histories.

## Courses and reference library

The [resource library](resources/README.md) groups university labs, official tool documentation, papers, GitHub examples, videos, and community discussions by project type. It maps all 29 portfolio catalog entries to learning tracks and gives each track a first exercise. References are separate from examples we have actually executed.

Our guided [university ASIC path](courses/university-asic/README.md) follows **GCD → dot product → processor** with a signed systolic extension. Start with the [GCD prediction](courses/university-asic/01-gcd-specification.md) and [run the first reference and monitor](courses/university-asic/02-run-the-bench.md). The course provides models, intentional faults and self-checking benches. Your first RTL implementation is the exercise. Use the [learning log](resources/LEARNING_LOG.md) to compare your prediction with the first failing waveform.

**Learning on Windows?** Follow the [small-step Windows setup guide](WINDOWS.md). Start by inspecting WSL, then get the tutorial files and run the Python-only documentation check. Install the simulation/MCP runtime when we reach that lesson.

## Choose your first result

| Lesson                                                        | Real-world use                                                            | What you will produce                                               | Needs                                                   |
| ------------------------------------------------------------- | ------------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------- |
| [1. First simulation](lessons/01-first-simulation.md)         | Check a small hardware block before integration                           | A passing counter test and waveform                                 | Node/npm, Podman                                        |
| [2. Count sensor events](lessons/02-event-counter.md)         | Count synchronous event pulses, holding during idle                       | RTL with reset, idle, event, and wrap checks; a deliberate failure  | Podman or Docker                                        |
| [3. MCP engineering workflow](lessons/03-mcp-workflow.md)     | Let a client collect repeatable review, simulation, and synthesis results | Eight JSON reports, including a detected assignment bug             | Node 20+, npm, Verilog/ASIC images                      |
| [4. Hardware checks in GitHub](lessons/04-hardware-ci.md)     | Catch regressions whenever RTL changes                                    | A workflow with a functional failure gate                           | A GitHub repository and Actions                         |
| [5. Measure matrix multiplication](lessons/05-gemm.md)        | Compare baseline and tiled GPU computation fairly                         | Correctness-checked FP32 results and charts                         | CUDA GPU/toolkit; recorded-data route needs only Python |
| [6. Generate and profile kernels](lessons/06-kernel-forge.md) | Compare kernel templates and reason about data movement                   | Device information, checked execution, and modeled Roofline reports | Python; execution also needs CUDA                       |
| [7. Explore a spiking tile](lessons/07-lif-model.md)          | Understand a reference model before editing neuromorphic RTL              | A small spike/refractory trace with assertions                      | Python 3; RTL comparison needs EDA tools                |
| [8. Plan the next experiment](lessons/08-next-experiments.md) | Turn an exercise or architecture idea into a testable task                | A concrete input/output contract and evidence checklist             | A text editor; runtime depends on project               |

**New to hardware?** Follow lessons 1 → 2 → 3 → 4. **Interested in GPU performance?** Start at lesson 5, then 6. **No GPU or simulator?** Use the recorded-data path in lesson 5 and the Python reference model in lesson 7.

## Start locally

```bash
git clone https://github.com/zesun33/hw-ml-tutorials.git
cd hw-ml-tutorials
./scripts/verify.sh --docs-only
./scripts/verify.sh
```

The final command checks the GCD and RV32I teaching monitors, runs the good event-counter test and checks that the broken counter fails for the intended reason. It uses Podman by default. `CONTAINER_RUNTIME=docker ./scripts/verify.sh` uses Docker. Images are pulled automatically if absent. Use `./scripts/verify.sh --models` for the local Python-only course checks. The [course guide](courses/university-asic/README.md) explains the optional companion repositories.

For the MCP lesson:

```bash
npm ci
podman pull ghcr.io/zesun33/verilog:v0.2.0
podman pull ghcr.io/zesun33/asic:v0.2.0
npm run mcp
```

Reports and generated files go under ignored `work/`. GPU lessons use upstream source checkouts under `work/`, rather than altering your installed tools or portfolio repos. Each lesson explains what success means and what it does not establish.

## Scope and reproducibility

Examples are learning-sized: the event input is already synchronous, the counter wraps modulo 16, and GPU runs measure kernels rather than complete application requests. Board input synchronization/debouncing, production interfaces, and deployment are follow-on engineering work.

The image defaults are pinned to `v0.2.0`; the MCP runner pins published server versions. [VERSIONS.md](VERSIONS.md) records tested upstream Git revisions. Keep your output and environment next to any reported result. [VERIFIED.md](VERIFIED.md) records what was actually executed here; CI is hardware-container coverage, not GPU or silicon qualification.

## Contribute another example

Use [the lesson template](lessons/TEMPLATE.md): practical problem, prerequisites, exact steps, expected result, a negative case, troubleshooting, and scope. Prefer a small self-checking fixture over screenshots of success. Extend an upstream tool in its own repository; keep the teaching workflow here.

Apache-2.0; see [LICENSE](LICENSE).
