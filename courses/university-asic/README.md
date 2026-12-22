# Guided university ASIC path

[All course resources](../../resources/README.md) · [Hardware sources](../../resources/hardware.md) · [Learning log](../../resources/LEARNING_LOG.md)

We will implement together in the selected order: **small ASIC → accelerator → processor**. At each step we explain the concept, ask for a prediction, write/run a small check, inspect the result, and update the lesson. This path is an independently authored adaptation of public teaching material, with original sources linked below.

## Sequence and completion criteria

| Stage | Original learning source | Our progression | Evidence before moving on |
|---|---|---|---|
| 1. GCD | [Berkeley GCD/coprocessor](https://eecs151.org/asic/lab2/docs/pg5-gcd-and-coprocessor/), [GCD chip lab](https://eecs151.org/asic/lab5/docs/pg1-lab/), [OpenROAD flow tutorial](https://openroad-flow-scripts.readthedocs.io/en/latest/tutorials/FlowTutorial.html) | Specification → software reference → tests → RTL → properties → synthesis → core implementation/layout | Correctness and backpressure checks, one detected bug, interpreted synthesis and timing reports under recorded constraints |
| 2. Dot-product accelerator | [Berkeley dot product](https://eecs151.org/asic/lab3/docs/pg7-dot-product/), [physical implementation](https://eecs151.org/asic/lab3/docs/pg8-dot-product-par/) | Arithmetic/reference → interface/FSM → memory → assertions → synthesis/implementation | Checked arithmetic, stalls, memory behavior, documented SRAM compatibility and physical metrics |
| 3. Processor | [MIT 6.375 Lab 2](https://csg.csail.mit.edu/6.375/6_375_2006_www/handouts/labs/lab2.pdf), [Berkeley 151T Forge](https://github.com/ucb-eecs151tapeout/151t-forge), [CMU 18-447 context](https://users.ece.cmu.edu/~jhoe/doku/doku.php?id=18-447_introduction_to_computer_architecture) | Select public ISA/starter → small instruction tests → datapath/control → hazards → implementation experiment | Instruction-level reference checks, hazard/branch tests, reproducible configuration, and analysis of a measured implementation bottleneck |

Start at [01 — GCD specification](01-gcd-specification.md). The course supplies independent arithmetic references, interface-only SystemVerilog starters, self-checking benches and intentional faults. Make your own prediction and first RTL attempt before asking an agent to review it. The benches can be exercised using recorded responses even when no design exists.

## Runnable course

| Exercise | First check from the tutorial root | Your implementation |
|---|---|---|
| [02 — GCD handshake](02-run-the-bench.md) | `./scripts/lab.sh gcd --models` | One subtraction per compute edge, bounded completion, stable stalls |
| [03 — INT4 dot product](03-accelerators.md) | `./scripts/lab.sh serial --models` | Eight lanes, signed bit planes and a parallel comparator |
| [03 — Systolic extension](03-accelerators.md) | `./scripts/lab.sh array --models` | Signed output-stationary 2×2 array |
| [04 — Processor](04-rv32.md) | `./scripts/lab.sh rv32 --models` | Seven RV32I instructions checked at retirement |

Run `./scripts/verify.sh --models` with Python 3.9+ for GCD and the processor. The accelerator models live in [cim-bit-serial-pe](https://github.com/zesun33/cim-bit-serial-pe) and [tiny-tpu-systolic-array](https://github.com/zesun33/tiny-tpu-systolic-array). Clone both beside this checkout or set `CIM_DIR` and `ARRAY_DIR` to their absolute paths. With both available, `./scripts/verify.sh --course` runs all five model and monitor checks, including their injected faults. Missing companions fail this combined command.

For a single exercise replace `--models` with `--bench` to validate its checker using recorded responses or `--rtl` to run your own design. These two modes use Bash with Podman or Docker and the Verilog v0.2.0 image. A local Icarus option is documented in [02](02-run-the-bench.md). The untouched starter deliberately fails. A passing monitor check establishes no student design, proof, synthesis or layout result.

## Tools we will connect

| Task | Portfolio tool |
|---|---|
| RTL review | `mcp-rtl-review`, guided by `hw-agent-skills` |
| Compilation/simulation | `mcp-verilog` |
| Python reference and scoreboard | `mcp-cocotb` |
| Properties and counterexamples | `mcp-formal` |
| Synthesis, hierarchy, latch checks | `mcp-yosys` |
| Placement, routing, timing | `mcp-openroad` |
| Layout inspection and selected checks | `mcp-gds` |
| Coordinating the ASIC stages | `agentic-asic` |
| Reproducible runtime and CI | `eda-docker-images`, `gh-actions-for-hw` |

These mappings describe intended use. Check the current toolchain, target-library availability, and actual supported requests before running a stage. Record exact tool revisions and commands with its result.

## Adaptations to keep explicit

The first GCD is a 12-bit unsigned positive-input core with one outstanding request. Berkeley's coprocessor adds FIFO buffering, and its chip lab adds IO cells, supply domains, and full-chip checks. Those are separate extensions beyond our initial core.

The Berkeley accelerator uses one SRAM. A register-backed warm-up may teach the arithmetic but does not complete that SRAM-based assignment. Physical macro integration needs compatible functional models, timing libraries, LEF, GDS, and supported flow configuration.

MIT's processor lab uses an existing two-stage SMIPSv2 design and historical commercial EDA tools. Berkeley's teaching stack has different source and runtime dependencies. CMU's public page points to Canvas for handouts. Our independent RV32I subset is an introductory exercise with a separate retirement contract.

An implemented core, a merged GDS file, a selected DRC/LVS check, and fabricated silicon are different evidence. Record clock target, technology/library, corner, and reported area definition for comparisons. If a flow relaxes the clock, evaluate that result against the changed constraint and keep the original target visible.
