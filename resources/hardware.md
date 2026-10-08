# Hardware courses, labs, and references

[Library index](README.md) · [Learning log](LEARNING_LOG.md) · [Our ASIC sequence](../courses/university-asic/README.md)

These are external sources and proposed exercises. None of the new university labs is recorded here as completed through our tools. Source review date: **2026-10-08**.

## RTL and verification

Use `hw-agent-scaffold`, `mcp-rtl-review`, `mcp-verilog`, `mcp-cocotb`, `mcp-yosys`, and `mcp-formal`. `hw-agent-skills` supplies review guidance; executing checks requires the corresponding runtime.

| Resource | Type | Use and adaptation |
|---|---|---|
| [HDLBits](https://hdlbits.01xz.net/wiki/Main_Page) | Exercises | Short Verilog problems. Begin with combinational logic, clocked registers, counters, and FSMs; reproduce a selected problem locally with our own testbench. |
| [MIT 6.004 Computation Structures, Spring 2017](https://ocw.mit.edu/courses/6-004-computation-structures-spring-2017/) | Course/reference | Digital abstraction through processors. Its original teaching environment differs from our Verilog/MCP flow; do not assume all original lab infrastructure is available. |
| [MIT OCW 6.111 Digital Systems Laboratory, Spring 2006](https://ocw.mit.edu/courses/6-111-introductory-digital-systems-laboratory-spring-2006/) | Archived course/labs | More digital/Verilog and FPGA practice; see the [university directory](universities.md#mit-and-mit-ocw) for public lab access and adaptation. |
| [cocotb 2.0 quickstart](https://docs.cocotb.org/en/v2.0.0/quickstart.html) | Exercise/reference | Python-driven hardware testing. This versioned page is reachable; the older `stable/quickstart.html` URL returned 404 during research. Match the API to our installed version. |
| [Yosys getting started](https://yosyshq.readthedocs.io/projects/yosys/en/latest/getting_started/) | Reference | Understand synthesis and inspect the resulting cells, hierarchy, and unintended latches. |
| [SymbiYosys FIFO tutorial](https://symbiyosys.readthedocs.io/en/latest/quickstart.html) | Exercise/reference | Assertions, a deliberate counterexample, cover traces, and FIFO parameter changes. Record assumptions, proof mode, and bounds when adapting to `mcp-formal`. |
| [Verilator user guide](https://verilator.org/guide/latest/index.html) | Reference | Compiler/linter behavior and diagnostics; use documentation matching the installed release. |
| [Icarus Verilog source](https://github.com/steveicarus/iverilog) | Source | Simulator build and supported behavior for our simulation runtime. |

**First exercise:** use the existing [event-counter lesson](../lessons/02-event-counter.md), explain why its broken variant fails, then write a FIFO contract before adding a new design. A passing review score is evidence about implemented rules; functional checks and formal properties answer different questions.

## ASIC implementation and processors

Use `agentic-asic` to coordinate stages, or call `mcp-yosys`, `mcp-openroad`, and `mcp-gds` individually after RTL checks. Runtime availability and target libraries must be checked before claiming a complete flow.

| Resource | Type | Use and access/tool differences |
|---|---|---|
| [Berkeley EECS 151/251A](https://eecs151.org/) | Course hub | Public digital design and ASIC/FPGA lab descriptions. Semester content can change; record the assignment snapshot when we start. |
| [Berkeley GCD and coprocessor, Lab 2](https://eecs151.org/asic/lab2/docs/pg5-gcd-and-coprocessor/) | Lab | Arithmetic, control/datapath, and FIFO-backed requests. Our first exercise starts with one request at a time; FIFO buffering is a later extension. |
| [Berkeley GCD block to chip, Lab 5](https://eecs151.org/asic/lab5/docs/pg1-lab/) | Lab | A 12-bit GCD, padframe, supplies, implementation, and layout checks. Core implementation alone does not satisfy the full chip assignment. |
| [Berkeley dot product, Lab 3](https://eecs151.org/asic/lab3/docs/pg7-dot-product/) | Lab | Ready/valid vectors of up to 32 elements, one SRAM, and assertions. A small register-backed warm-up changes the assignment's storage requirement. |
| [Berkeley dot-product place and route](https://eecs151.org/asic/lab3/docs/pg8-dot-product-par/) | Lab | Macro integration, floorplan, timing, and area. The commercial course flow needs an explicit open-source adaptation and compatible SRAM views. |
| [Berkeley Spring 2026 ASIC lab sources](https://github.com/EECS-151/asic-labs-sp26) | Archived source | Public starter repository. An archived semester and the current website can differ; select a compatible snapshot rather than mixing them silently. |
| [MIT 6.375 Lab 2, February 2006](https://csg.csail.mit.edu/6.375/6_375_2006_www/handouts/labs/lab2.pdf) | Archived lab | Two-stage SMIPSv2 ASIC implementation and optimization. Assumes a processor from Lab 1 and uses historical commercial tools; useful objectives, substantial adaptation. |
| [CMU 18-447, Spring 2024 public page](https://users.ece.cmu.edu/~jhoe/doku/doku.php?id=18-447_introduction_to_computer_architecture) | Course/reference | Pipelined RISC control/datapath and Verilog processor design. Handouts point to Canvas. The previously found `course.ece.cmu.edu/~ece447/s15/...lab3.pdf` URL redirects here, not to a usable PDF; do not treat it as a public starter kit. |
| [CMU 18-725](https://courses.ece.cmu.edu/18725) | Course description | Advanced digital IC design context; a complete public executable lab package was not established. |
| [MIT OCW 6.823 Computer System Architecture, Fall 2005](https://ocw.mit.edu/courses/6-823-computer-system-architecture-fall-2005/) | Archived course/reference | Processor and memory-system concepts with assignments; background for the processor stage, not a verified drop-in RTL starter. |
| [Berkeley 151T Forge](https://github.com/ucb-eecs151tapeout/151t-forge) | Teaching source | Processor/tapeout teaching material using Chisel/Sodor and Hammer. Check its setup and dependencies before selecting the processor stage. |
| [DTU Introduction to Chip Design](https://github.com/os-chip-design/chip-design-intro) | Course/lab source | Open-source chip-design exercises, including flow exploration and formal work. Its LibreLane flow is an alternative learning baseline, not an `agentic-asic` integration already demonstrated here. |
| [DTU chip-design booklet](https://www.imm.dtu.dk/~masca/chip-design-book.pdf) | Reference | Companion explanations for the DTU course; use the repository for current lab instructions. |
| [OpenROAD flow tutorial](https://openroad-flow-scripts.readthedocs.io/en/latest/tutorials/FlowTutorial.html) | Tutorial/reference | Follow RTL-to-layout stages and understand reports before adapting our orchestrator. |
| [OpenROAD GCD design source](https://github.com/The-OpenROAD-Project/OpenROAD-flow-scripts/tree/master/flow/designs/src/gcd) | Source | A small upstream implementation-flow example; keep its revision and configuration with any comparison. |
| [MICRO 2022 OpenROAD tutorial](https://the-openroad-project.github.io/micro2022tutorial/) | Archived tutorial | Physical-flow operation, debugging, and design metrics; assumes prior RTL knowledge and does not teach RTL verification. |
| [MICRO tutorial repository](https://github.com/The-OpenROAD-Project/micro2022tutorial) | Source | Companion setup and exercises for the workshop. |
| [KLayout manual](https://www.klayout.de/doc/manual/index.html) | Reference | Layout viewing and checking concepts for `mcp-gds`. A geometry check depends on its deck; technology-specific DRC/LVS needs corresponding setup. |

**First exercise:** follow our [GCD specification](../courses/university-asic/01-gcd-specification.md). Then build tests and RTL, add properties, synthesize, and implement under an explicit fixed clock and technology. A flow's process exit status alone does not establish zero violations or correct functionality. If a tool changes the clock target, report the change before comparing timing results.

### OpenROAD videos and companion links

These links and titles were collected from the [official OpenROAD video page](https://openroad.org/resources/videos). Use the [flow tutorial](https://openroad-flow-scripts.readthedocs.io/en/latest/tutorials/FlowTutorial.html) and the upstream [flow repository](https://github.com/The-OpenROAD-Project/OpenROAD-flow-scripts) as written companions. The list preserves the publisher's numbering; it does not imply we watched every video or verified every description link.

| Video | When to use it |
|---|---|
| [1. Install ORFS locally](https://www.youtube.com/watch?v=sn2noidOHh8) | Host installation reference |
| [2. Install ORFS using Docker](https://www.youtube.com/watch?v=XFwMEb8Qry0) | Container installation reference |
| [2.1. Directory structure and file formats](https://www.youtube.com/watch?v=V0bv5LOxqmM) | Before navigating generated artifacts |
| [2.2. Include constraints](https://www.youtube.com/watch?v=hi9fYf_JVok) | Before choosing clock and IO constraints |
| [3.1. Default configuration](https://www.youtube.com/watch?v=Uxll2oKzmBo) | Before configuring a design |
| [3.2. Run the flow with make](https://www.youtube.com/watch?v=IAUs7kRlCqA) | First upstream flow run |
| [3.3. Synthesis, floorplan, STA logs](https://www.youtube.com/watch?v=P5tPacZRvYE) | Interpreting early-stage reports |
| [3.4. Placement, CTS, routing logs](https://www.youtube.com/watch?v=IH1oWFK_2BY) | Interpreting physical-design reports |
| [3.5. Final checks](https://www.youtube.com/watch?v=2hLSizVe-sE) | Understanding flow completion checks |
| [4.1. GUI and floorplan](https://www.youtube.com/watch?v=OQ4mMeOcSKM) | Inspecting a floorplan |
| [4.2. CTS GUI](https://www.youtube.com/watch?v=2vTwd6zeUc4) | Inspecting the clock tree |
| [4.3. Route heatmap and metal fillers](https://www.youtube.com/watch?v=Xu9v7NK5Y-0) | Inspecting routing and finishing |
| [5.1. Macro-placement configuration](https://www.youtube.com/watch?v=CDX4lIl-S2M) | Before the SRAM-backed dot-product stage |
| [6.1. Autotuner overview/prerequisites](https://www.youtube.com/watch?v=_4TlY-Ha2Is) | After a reproducible baseline |
| [6.2. Run the autotuner](https://www.youtube.com/watch?v=hYVS3gueqio) | Design-space exploration |
| [7. Quality-of-results checking](https://www.youtube.com/watch?v=20lnvi7R2xc) | Comparing results under matched conditions |
| [8.1. File an issue and generate a testcase](https://www.youtube.com/watch?v=6Vf3Pkex51A) | Reducing a reproducible tool failure |
| [8.3. OpenROAD pull-request example](https://www.youtube.com/watch?v=TzvdQz91yhE) | Upstream contribution reference |
| [8.4. Useful resources](https://www.youtube.com/watch?v=rhaQgdj1wZw) | Further discovery |
| [OpenROAD GUI demo](https://www.youtube.com/watch?v=5lkKp-gL1Ow) | Supplementary GUI introduction |
| [Inspect designs in the GUI](https://www.youtube.com/watch?v=NuFJLy9ywVg) | Supplementary inspection walkthrough |
| [OpenROAD at Latch-up 2023](https://www.youtube.com/watch?v=DuqdMc4Kc3k) | Broader project context |

## FPGA

| Resource | Type | Connection |
|---|---|---|
| [Berkeley EECS 151 FPGA labs](https://eecs151.org/fpga/) | Labs | Sequential logic, input conditioning, ready/valid, UART, FIFO, and memory. The original board/tool setup differs from our iCE40/ECP5 flow. |
| [nextpnr](https://github.com/YosysHQ/nextpnr) | Source/reference | Place-and-route backend relevant to `mcp-fpga`; select a supported device and board-specific constraints. |
| [Project IceStorm](https://github.com/YosysHQ/icestorm) | Source/reference | iCE40 bitstream tooling and documentation. |
| [MIT 6.111 public labs](https://ocw.mit.edu/courses/6-111-introductory-digital-systems-laboratory-spring-2006/pages/labs/) | Archived labs | Further lab exercises; the original hardware/toolchain is different from our supported boards. |

**First exercise:** simulate a counter, implement it for a supported board, then check observed counting/reset behavior. A generated bitstream and a dry-run programming command do not establish that a board was programmed successfully.

## Circuits and SPICE

| Resource | Type | Connection |
|---|---|---|
| [MIT 6.002 Circuits and Electronics, Spring 2007](https://ocw.mit.edu/courses/6-002-circuits-and-electronics-spring-2007/) | Course | Circuit theory, dynamics, assignments, and lecture videos. Adapt a selected analytical problem to an ngspice netlist. |
| [ngspice tutorials](https://ngspice.sourceforge.io/tutorials.html) | Reference hub | Beginner tutorial, control-language scripting, manual, model parameters, and publisher-listed videos. |
| [ngspice beginner tutorial](https://ngspice.sourceforge.io/ngspice-tutorial.html) | Tutorial | First netlists and analyses for `mcp-spice`. |
| [IISc introductory ngspice video](https://www.youtube.com/watch?v=m621rS1pdwA) | Video | Listed by the ngspice tutorial page; optional viewing companion. |

**First exercise:** an RC charging transient. Predict the voltage at one time constant, simulate, and compare. Device-specific FeFET/CIM conclusions require justified, calibrated models beyond this circuit exercise.

## Spiking neurons and AER

| Resource | Type | Connection |
|---|---|---|
| [EPFL Neuronal Dynamics online book](https://neuronaldynamics.epfl.ch/online/) | Book/reference | Begin with integrate-and-fire dynamics, reset, and refractory behavior. |
| [EPFL leaky-integrate-and-fire exercises](https://neuronaldynamics-exercises.readthedocs.io/en/latest/exercises/leaky-integrate-and-fire.html) | Exercises | Input-driven neuron simulation; map the chosen update convention to our Python model before comparing RTL. |
| [EPFL teaching materials and lectures](https://neuronaldynamics.epfl.ch/lectures.html) | Videos/reference | Chapter-based explanations with exercise links. |
| [snnTorch tutorials](https://snntorch.readthedocs.io/en/latest/tutorials/index.html) | Tutorials | Software spiking-network exercises; network learning and RTL neuron validation are separate stages. |

**First exercise:** use [our LIF lesson](../lessons/07-lif-model.md) to predict a short membrane/spike trace. Then compare `lif-spiking-core` under matching reset, threshold, leak, saturation, and refractory rules. Adapt `hw-verification-suite` scoreboards and `mcp-cocotb` to the actual interface. Add AER ordering/backpressure checks before treating a neuron test as a mesh test.

## Systolic arrays and CIM

| Resource | Type | Connection |
|---|---|---|
| [Berkeley dot-product lab](https://eecs151.org/asic/lab3/docs/pg7-dot-product/) | Lab | Arithmetic/FSM/memory foundation for the three architecture drafts. |
| [Google TPU paper](https://arxiv.org/abs/1704.04760) | Research reference | Accelerator organization and system context; it is not a starter RTL assignment or a performance target established for our draft. |
| [MIT Eyeriss](https://eyeriss.mit.edu/) | Research reference | Dataflow and data-movement studies for accelerator design. |
| [Stanford CS217 Hardware Accelerators for ML](https://cs217.stanford.edu/) | Course/reference | Public Winter 2026 course overview; C++/SystemC, HLS, and cloud-FPGA work need different tools from our RTL ASIC flow. Public GitHub templates are listed with snapshot limits in the [university directory](universities.md#stanford). |
| [Timeloop/Accelergy documentation](https://timeloop.csail.mit.edu/) | Reference | Architecture, mapping, and energy/area modeling; outputs are estimates under specified assumptions. |
| [Timeloop/Accelergy exercises](https://github.com/Accelergy-Project/timeloop-accelergy-exercises) | Exercises/source | Guided mapping and modeling experiments. External software, not an existing MCP integration in this portfolio. |
| [NeuroSim version hub](https://github.com/neurosim/NeuroSim) | Research source | CIM/device/circuit modeling reference. Select and record a branch/version and inspect its assumptions before using results. |

**First exercise:** define exact signed integer dot-product behavior, accumulator width, and overflow semantics, then check a tiny software reference. Move to a 2×2 schedule for `tiny-tpu-systolic-array` or bit-serial accumulation for `cim-bit-serial-pe`. `neuro-cim-tile` requires separate digital and device-model validation. These three repositories are architecture drafts; the resources do not convert them into implemented designs.

## Community discoveries and practical experience

| Resource | Type/status | How to use it |
|---|---|---|
| [DTU/open-source chip-learning Reddit discussion](https://www.reddit.com/r/chipdesign/comments/1lhhumo/) | Community; found in earlier research, direct refetch unavailable | Discovery trail to the DTU exercises, not a required dependency. Use the primary course repository above. |
| [Solo ASIC tapeout Reddit discussion](https://www.reddit.com/r/chipdesign/comments/1q4kvxt/solo_asic_tapeout_on_a_budget_detailed_write_up/) | Community | Questions and experience around a design journey. |
| [Author's BLAKE2s accelerator write-up](https://essenceia.github.io/projects/blake2s_hashing_accelerator_a_solo_tapeout_journey/) | Author experience | Study interface, verification, and implementation choices. Tapeout/fabrication statements in an author's dated article do not establish silicon results for our projects. |

Use discussions to find ideas and failure modes; use primary assignments and tool documentation to define our experiment, and our own recorded checks to establish its outcome.
