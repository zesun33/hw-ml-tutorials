# University course directory

[Subject index](README.md) · [Hardware](hardware.md) · [GPU/ML systems](ml-systems.md) · [Learning log](LEARNING_LOG.md)

Researched **2026-10-08**. There are public course-owned repositories as well as personal solution repositories on GitHub. Prefer the course's own website and starters when selecting a problem. Public availability, a redistribution license, a usable runtime, and open access to a grader are separate facts.

## CMU

| Course/material | Public source and access evidence | Connection and useful first task |
|---|---|---|
| 15-418/618 Parallel Computer Architecture and Programming, Fall 2026 | [Current course](https://www.cs.cmu.edu/~418/), [assignments](https://www.cs.cmu.edu/~418/assignments.html), [assignment 1 handout](https://www.cs.cmu.edu/~418/doc/asst1_handout.pdf), [course starter](https://github.com/cmu15418f26/asst1). The handout explicitly gives this GitHub URL; remote HEAD was reachable. Later assignments on the current page link to campus Autolab. | `parallel-computing-lab`: begin with one CPU/threaded problem. `kernel-forge`/CUDA projects: use public GPU material where available. Current starter includes SIMD/ISPC concepts; adapting to OpenMP changes the exercise. |
| 15-418 older course repository | [cmu15418/assignment1](https://github.com/cmu15418/assignment1) is public and described as course assignment code; prefer the handout-linked current starter above for clear semester provenance. | Alternate reference after comparing snapshots; do not combine harnesses from different semesters. |
| 15-418/618 archives | [Fall 2024 assignments](https://www.cs.cmu.edu/afs/cs/academic/class/15418-f24/www/assignments.html), [Spring 2012 course](https://www.cs.cmu.edu/afs/cs/academic/class/15418-s12/www/). Public pages describe CUDA and CPU-parallel tasks, with access differing by semester. | Candidate CUDA renderer or OpenMP routing exercises after simpler correctness baselines. |
| 10-414/714 Deep Learning Systems | [Course](https://dlsyscourse.org/), [assignments](https://dlsyscourse.org/assignments/), [official course GitHub organization](https://github.com/dlsyscourse), [lectures](https://dlsyscourse.org/lectures/). The assignment page directly links notebooks and repositories. | CPU/GPU tensor operations, autodiff, and ML systems; useful for `kernel-forge`, attention, and inference foundations. Start at HW0, then work consecutively. |
| Deep Learning Systems public starters | [HW0](https://github.com/dlsyscourse/hw0), [HW1](https://github.com/dlsyscourse/hw1), [HW2](https://github.com/dlsyscourse/hw2), [public notebooks](https://github.com/dlsyscourse/public_notebooks). HW0–2 links are live on the current course page. HW3/HW4 are placeholders there at this research snapshot; `dlsyscourse/hw3` was not confirmed publicly reachable. | Attempt local/notebook checks. The course's mugrade submission service expects an enrolled/waitlisted account; do not assume self-study access to that service. |
| 18-447 Introduction to Computer Architecture | [Public Spring 2024 course page](https://users.ece.cmu.edu/~jhoe/doku/doku.php?id=18-447_introduction_to_computer_architecture). Public overview/notes links; handouts point to Canvas. The old direct lab-PDF URL now redirects to this page. | Processor control/datapath background. A complete currently reachable course-owned GitHub RTL starter was not established in this search. Personal GitHub solutions are not a substitute for verifying the original assignment. |
| 18-725 Advanced Digital IC Design | [Official course description](https://courses.ece.cmu.edu/18725). Public course context; full executable lab package not established. | Advanced ASIC design reference for `agentic-asic`; not the first independently runnable lab choice. |

**Practical CMU choices:** current 15-418 assignment 1 for CPU work, and Deep Learning Systems HW0 for ML systems. Finding those public starters does not remove the access limits of the separate processor/ASIC courses.

## Stanford

| Course/material | Public source and access evidence | Connection and useful first task |
|---|---|---|
| CS149 Parallel Computing | [Course entry](https://cs149.stanford.edu/) currently resolves to a Fall 2025 page; [course GitHub organization](https://github.com/stanford-cs149) has public assignment repositories. | Strong CPU/GPU learning route for `parallel-computing-lab`, `cuda-memory-benchmark`, `cuda-gemm-optimization`, and `kernel-forge`. |
| CS149 assignment 1 | [CPU performance/SIMD/thread starter](https://github.com/stanford-cs149/asst1). README includes assignment instructions and local-machine discussion; some sections use ISPC or campus datasets. | Start with one threaded workload and compare against its serial result before timing. |
| CS149 assignment 2 | [Task execution library](https://github.com/stanford-cs149/asst2). Public starter/tests and assignment text. Original performance setup uses an AWS CPU instance. | Thread pools and task graphs after the first CPU exercises; report local hardware when adapting. |
| CS149 CUDA introductions | [intro_to_cuda](https://github.com/stanford-cs149/intro_to_cuda), [cuda_tutorial](https://github.com/stanford-cs149/cuda_tutorial). Both are listed in the course GitHub organization; the former was opened directly during research. | Small kernel/debugging exercises before a full assignment. |
| CS149 assignment 3 | [CUDA renderer](https://github.com/stanford-cs149/asst3). Public instructions and starter with SAXPY, scan, and rendering work. | Begin with SAXPY correctness and transfer-versus-kernel timing, then move to scan/rendering. |
| CS149 later accelerator/kernel material | [Trainium2 assignment](https://github.com/stanford-cs149/asst4-trainium2), [kernel assignment](https://github.com/stanford-cs149/asst5-kernels), [cs149gpt](https://github.com/stanford-cs149/cs149gpt). Public course repositories; the first two were opened directly, and the organization lists the third. | Additional accelerator/GPU references after the baseline. Trainium-specific execution needs its own runtime/hardware and is not a CUDA or ASIC-MCP substitute. |
| CS217 Hardware Accelerators for ML, Winter 2026 | [Official course](https://cs217.stanford.edu/), [course-site source](https://github.com/cs217/cs217.github.io). Public overview describes C++/SystemC, HLS, and cloud FPGA implementation. | Dataflow, precision, locality, and accelerator design; relevant to dot product, systolic/CIM drafts, and GPU/ML comparisons. Our RTL ASIC toolchain does not provide the entire original HLS/cloud flow. |
| CS217 public templates | [Course organization](https://github.com/cs217), [LeNet assignment template](https://github.com/cs217/lenet-assignment), [example student-code template](https://github.com/cs217/example_student_code), [final-project skeleton](https://github.com/cs217/final-project-skeleton). Organization listings show older templates; LeNet was opened directly. | Source references to inspect. Legacy Scala/template content is not evidence that all Winter 2026 HLS labs are publicly packaged or compatible with our runtime. |
| CS231n Deep Learning for Computer Vision | [Spring 2025 assignments](https://cs231n.stanford.edu/2025/assignments.html), [course notes](https://cs231n.github.io/). Public assignment/notes pointers; grading and some video access are separate. | Model/numerical foundations before the ResNet inference plan or attention implementation. Choose a small tensor/gradient correctness exercise first. |

**Practical Stanford choices:** CS149's CUDA introduction or SAXPY warm-up for GPU work; CS149 assignment 1 for CPU work. CS217 supplies accelerator context while Berkeley remains our selected RTL lab path.

## MIT and MIT OCW

| Course/material | Public source | Connection and access differences |
|---|---|---|
| OCW 6.004 Computation Structures, Spring 2017 | [Course, lectures, and exercises](https://ocw.mit.edu/courses/6-004-computation-structures-spring-2017/) | Digital/processor foundations. Translate selected concepts to our RTL instead of assuming its original lab environment matches. |
| OCW 6.111 Introductory Digital Systems Laboratory, Spring 2006 | [Course](https://ocw.mit.edu/courses/6-111-introductory-digital-systems-laboratory-spring-2006/), [public labs](https://ocw.mit.edu/courses/6-111-introductory-digital-systems-laboratory-spring-2006/pages/labs/) | FSMs, Verilog, and FPGA exercises for `mcp-verilog`, `mcp-cocotb`, and `mcp-fpga`. Archived board and vendor-tool requirements need adaptation. |
| MIT 6.375 Lab 2, 2006 | [Two-stage SMIPSv2 ASIC lab PDF](https://csg.csail.mit.edu/6.375/6_375_2006_www/handouts/labs/lab2.pdf) | Public MIT lab handout, separate from the OCW entries. Assumes prior processor RTL and historical commercial tools; processor-stage optimization objectives for `agentic-asic`. |
| OCW 6.823 Computer System Architecture, Fall 2005 | [Course and assignments](https://ocw.mit.edu/courses/6-823-computer-system-architecture-fall-2005/) | Processor/memory-system reasoning. Reference and problems, not a verified standalone RTL-to-GDS package. |
| OCW 6.172 Performance Engineering, Fall 2018 | [Projects and starter downloads](https://ocw.mit.edu/courses/6-172-performance-engineering-of-software-systems-fall-2018/pages/projects/), [complete resource/video hub](https://ocw.mit.edu/courses/6-172-performance-engineering-of-software-systems-fall-2018/download) | CPU profiling, measurement, and optimization. Original Cilk/workflow assumptions differ from our OpenMP track. |
| OCW 6.002 Circuits and Electronics, Spring 2007 | [Course, assignments, and videos](https://ocw.mit.edu/courses/6-002-circuits-and-electronics-spring-2007/) | Start with RC dynamics and adapt to `mcp-spice`; physical lab hardware and calibrated device models are separate. |
| OCW 18.065 Matrix Methods, Spring 2018 | [Course/videos/problem sets](https://ocw.mit.edu/courses/18-065-matrix-methods-in-data-analysis-signal-processing-and-machine-learning-spring-2018/) | Math foundations for GEMM, models, and accelerator references. |
| MIT 18.065 later course source | [mitmath/18065](https://github.com/mitmath/18065) | Public course repository describes a later offering; do not label it as the identical Spring 2018 OCW snapshot. |
| MIT 6.S191 Introduction to Deep Learning | [Course](https://introtodeeplearning.com/), [MITDeepLearning lab repository](https://github.com/MITDeepLearning/introtodeeplearning) | Public ML notebooks and videos. A separate MIT course source, not an OCW page. The older `aamini/introtodeeplearning` URL redirects to this organization. |
| MIT Missing Semester | [Archived Git lesson](https://missing.csail.mit.edu/2020/version-control/) | Tooling/Git foundations supporting all projects; use it alongside our multi-repository sync guide. |

**Practical MIT choices:** 6.111 for digital/FPGA exercise ideas, 6.172 for performance methodology, and 6.002 for a SPICE-backed circuit problem. Use 18.065/6.S191 as supporting foundations when needed rather than delaying the selected GCD implementation until all courses are finished.

## Berkeley, DTU, and EPFL

| Institution/material | Sources | Role in our learning path |
|---|---|---|
| Berkeley EECS151 ASIC | [GCD](https://eecs151.org/asic/lab2/docs/pg5-gcd-and-coprocessor/), [GCD chip](https://eecs151.org/asic/lab5/docs/pg1-lab/), [dot product](https://eecs151.org/asic/lab3/docs/pg7-dot-product/), [place and route](https://eecs151.org/asic/lab3/docs/pg8-dot-product-par/), [Spring 2026 source](https://github.com/EECS-151/asic-labs-sp26) | Selected arithmetic/ASIC progression. Commercial tools, padframe integration, and SRAM macros require explicit adaptation. |
| Berkeley 151T | [151T Forge](https://github.com/ucb-eecs151tapeout/151t-forge) | Public processor/tapeout candidate; inspect Chisel/Sodor/Hammer setup before selecting stage 3. |
| Berkeley CS267 | [Spring 2025 matrix-multiply assignment](https://sites.google.com/lbl.gov/cs267-spr2025/hw-1), [starter](https://github.com/Berkeley-CS267/HW1) | CPU GEMM and memory-locality practice; original Perlmutter environment differs from local hardware. |
| DTU chip-design introduction | [Course repository](https://github.com/os-chip-design/chip-design-intro), [booklet](https://www.imm.dtu.dk/~masca/chip-design-book.pdf) | Open-source-flow exercises, useful as an independent baseline alongside our MCP/orchestrator adaptation. |
| EPFL Neuronal Dynamics | [Online book](https://neuronaldynamics.epfl.ch/online/), [LIF exercises](https://neuronaldynamics-exercises.readthedocs.io/en/latest/exercises/leaky-integrate-and-fire.html), [lecture materials](https://neuronaldynamics.epfl.ch/lectures.html) | Mathematical/software foundations for LIF model and RTL comparisons. |

## Selecting and recording a course task

Keep our chosen GCD → dot product → processor order. When we branch into another portfolio area, choose one small public exercise from the relevant row. Record the exact source snapshot and dependency changes in the [learning log](LEARNING_LOG.md), then turn the checked adaptation into a lesson using [our template](../lessons/TEMPLATE.md).

Search results included independently posted assignment solutions, but those were not promoted to course-owned starters. A repository whose name matches a course is not enough to establish provenance. Where only an overview, organization listing, or unavailable link was found, the table says so. No cloud instances, grader accounts, course enrollments, or new hardware/software installations were created by this research.
