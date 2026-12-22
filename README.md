# RTL verification and ML systems experiments

<!-- BEGIN GENERATED PROJECT GUIDE -->

## Hardware verification experiments

Test hardware interfaces with executable reference models, SystemVerilog monitors and injected faults.

Five monitor configurations cover GCD, parallel and serial INT4 dot products, signed matrix multiplication and RV32I subset instruction retirement.

The monitors detected all 35 injected faults on replayed transactions. The event-counter RTL also passed a separate positive test and failed on the injected bug.

[Verification results and fault coverage](VERIFIED.md)

Run `./scripts/verify.sh --course` with the INT4 and systolic repositories alongside this checkout.

**Related projects:** [hw-agent-scaffold](https://github.com/zesun33/hw-agent-scaffold), [mcp-rtl-review](https://github.com/zesun33/mcp-rtl-review), [cuda-gemm-optimization](https://github.com/zesun33/cuda-gemm-optimization), [kernel-forge](https://github.com/zesun33/kernel-forge), [lif-spiking-core](https://github.com/zesun33/lif-spiking-core).

[Choose another project](https://github.com/zesun33/personal-projects/blob/main/GETTING_STARTED.md).
<!-- END GENERATED PROJECT GUIDE -->

For new setups, use Python 3.12 and Node.js 22. The reference models run on Python 3.9+. The MCP workflows need Node.js 20+ and npm. The Verilog simulator runs separately.

## Reproduce the experiments

The [execution record](VERIFIED.md) separates event-counter RTL simulations from interface checks that replay model outputs. The MCP client captures RTL review, simulation and synthesis results as JSON.

The [ASIC specifications](courses/university-asic/README.md) include timing contracts, fault cases and implementation instructions. The [reference library](resources/README.md) links the design notes to tool documentation and university materials. The [Windows guide](WINDOWS.md) covers WSL setup.

| Experiment                                                        | Real-world use                                                            | What you will produce                                               | Needs                                                   |
| ------------------------------------------------------------- | ------------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------- |
| [1. First simulation](lessons/01-first-simulation.md)         | Check a small hardware block before integration                           | A passing counter test and waveform                                 | Node/npm, Podman                                        |
| [2. Count sensor events](lessons/02-event-counter.md)         | Count synchronous event pulses, holding during idle                       | RTL with reset, idle, event, and wrap checks; a deliberate failure  | Podman or Docker                                        |
| [3. MCP engineering workflow](lessons/03-mcp-workflow.md)     | Let a client collect repeatable review, simulation, and synthesis results | Eight JSON reports, including a detected assignment bug             | Node 20+, npm, Verilog/ASIC images                      |
| [4. Hardware checks in GitHub](lessons/04-hardware-ci.md)     | Catch regressions whenever RTL changes                                    | A workflow with a functional failure gate                           | A GitHub repository and Actions                         |
| [5. Measure matrix multiplication](lessons/05-gemm.md)        | Compare baseline and tiled GPU computation fairly                         | Correctness-checked FP32 results and charts                         | CUDA GPU/toolkit; recorded-data route needs only Python |
| [6. Generate and profile kernels](lessons/06-kernel-forge.md) | Compare kernel templates and reason about data movement                   | Device information, checked execution, and modeled Roofline reports | Python; execution also needs CUDA                       |
| [7. Explore a spiking tile](lessons/07-lif-model.md)          | Understand a reference model before editing neuromorphic RTL              | A small spike/refractory trace with assertions                      | Python 3; RTL comparison needs EDA tools                |
| [8. Plan the next experiment](lessons/08-next-experiments.md) | Turn an architecture proposal into a testable task                | A concrete input/output contract and evidence checklist             | A text editor; runtime depends on project               |

The event counter and its deliberately broken variant use the same testbench. A valid run must catch the broken variant at the expected assertion.

## Start locally

```bash
git clone https://github.com/zesun33/hw-ml-tutorials.git
cd hw-ml-tutorials
./scripts/verify.sh --docs-only
./scripts/verify.sh
```

The final command checks the GCD and RV32I monitors, runs the good event-counter test and checks that the broken counter fails for the intended reason. It uses Podman by default. `CONTAINER_RUNTIME=docker ./scripts/verify.sh` uses Docker. Images are pulled automatically if absent. Use `./scripts/verify.sh --models` for the local Python-only checks. The [course guide](courses/university-asic/README.md) explains the optional companion repositories.

Run the MCP workflow with the following commands.

```bash
npm ci
podman pull ghcr.io/zesun33/verilog:v0.2.0
podman pull ghcr.io/zesun33/asic:v0.2.0
npm run mcp
```

Reports and generated files go under ignored `work/`. GPU experiments use independent source checkouts under `work/`.

## Scope and reproducibility

The event input is synchronous, the counter wraps modulo 16, and GPU measurements cover kernel time. Board input synchronization/debouncing, production interfaces, and deployment are follow-on engineering work.

The image defaults are pinned to `v0.2.0`; the MCP runner pins published server versions. [VERSIONS.md](VERSIONS.md) records tested upstream Git revisions. Keep your output and environment next to any reported result. [VERIFIED.md](VERIFIED.md) records what was actually executed here; CI is hardware-container coverage, not GPU or silicon qualification.

## Contribute another example

Use [the lesson template](lessons/TEMPLATE.md): practical problem, prerequisites, exact steps, expected result, a negative case, troubleshooting, and scope. Prefer a small self-checking fixture over screenshots of success. Extend an upstream tool in its own repository; keep the teaching workflow here.

Apache-2.0; see [LICENSE](LICENSE).
