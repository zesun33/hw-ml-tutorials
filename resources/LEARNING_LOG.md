# Learning log

[Library index](README.md) · [Our ASIC path](../courses/university-asic/README.md)

Make a prediction, try the exercise by hand, inspect the output and record your findings. The table distinguishes the available teaching tools from completed student work. See [VERIFIED.md](../VERIFIED.md) for checks on the fixtures.

## Current sequence

| Order | Exercise | Current state | Next evidence needed |
|---|---|---|---|
| 1 | GCD core → ASIC implementation | [Model and bench available](../courses/university-asic/02-run-the-bench.md) | Predict arithmetic and backpressure, then write and test the first RTL |
| 2 | Dot-product accelerator | [INT4 model and comparator checks](../courses/university-asic/03-accelerators.md) | Implement the register-backed pair before studying SRAM |
| 3 | Processor | [RV32I subset model and program](../courses/university-asic/04-rv32.md) | Predict retirement trace and implement a first core |

## Other learning tracks

| Track | State | Proposed first task |
|---|---|---|
| RTL and verification | References collected; existing counter lesson available | Explain the intentional counter failure, then specify a FIFO |
| FPGA | References collected | Choose a supported board; simulate before implementing |
| Circuits/SPICE | References collected | Predict and simulate an RC transient |
| Spiking/AER | References collected; existing Python LIF lesson available | Match the model's update convention before comparing RTL |
| Systolic/CIM | Forwarding and direct GEMM references available | Draw the 2×2 schedule and inspect active PEs before writing RTL |
| GPU kernels/memory | References collected; existing GEMM/kernel lessons available | Correctness check, then one matched performance experiment |
| CPU parallelism | References collected | Complete a serial/OpenMP reduction |
| Attention/inference | References collected; project implementations remain planned | Build one correctness baseline |
| MCP workflows | References collected; existing MCP lesson available | Inspect one successful and one failing request |
| Containers/CI/Git/releases | References collected; existing CI lesson available | Trace a local failure into CI |
| Rust | References collected; follow existing fundamentals plan | Ownership/borrowing exercises before the systems bridge |
| Portfolio/teaching | References collected | Explain one checked result with its limitations |

## Record each new experiment

Copy this small record when an exercise begins; do not mark it completed before inspecting the actual output.

```text
Exercise and status:
Original source URL, snapshot/revision, and attribution:
Our adaptation and omitted requirements:
Concept explained:
Prediction before execution:
Input/output contract and correctness reference:
Tool versions, image tags/digests, hardware or PDK:
Exact commands or MCP requests:
Observed output and artifact paths:
Manual first attempt and first divergent cycle:
Separate agent-assisted change, tool calls and comparison:
Difference from the prediction:
Failure case and what detected it:
Limits of the result:
Next small step:
```

Generated output belongs under ignored `work/` unless a compact, reviewed result is deliberately added as teaching evidence. Keep source lessons and fixtures in the repository; keep secrets and machine-specific output out of published artifacts.
