# Learning log

[Library index](README.md) · [Our ASIC path](../courses/university-asic/README.md)

We learn together: explain one step, predict, implement/run, inspect, and record. Updated **2026-10-08**. This log tracks new course-driven work; previous runnable examples remain documented in [VERIFIED.md](../VERIFIED.md).

## Current sequence

| Order | Exercise | Current state | Next evidence needed |
|---|---|---|---|
| 1 | GCD core → ASIC implementation | Initial specification written; no new RTL/flow run | Discuss arithmetic and handshake predictions, then build a reference and tests |
| 2 | Dot-product accelerator | External lab selected; adaptation not implemented | Freeze arithmetic and SRAM interface requirements after GCD |
| 3 | Processor | Public candidates collected; final ISA/source choice pending | Select compatible public starter and define instruction-level reference checks |

## Other learning tracks

| Track | State | Proposed first task |
|---|---|---|
| RTL and verification | References collected; existing counter lesson available | Explain the intentional counter failure, then specify a FIFO |
| FPGA | References collected | Choose a supported board; simulate before implementing |
| Circuits/SPICE | References collected | Predict and simulate an RC transient |
| Spiking/AER | References collected; existing Python LIF lesson available | Match the model's update convention before comparing RTL |
| Systolic/CIM | References collected; architecture drafts remain drafts | Define signed arithmetic, then a small dot product |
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
Difference from the prediction:
Failure case and what detected it:
Limits of the result:
Next small step:
```

Generated output belongs under ignored `work/` unless a compact, reviewed result is deliberately added as teaching evidence. Keep source lessons and fixtures in the repository; keep secrets and machine-specific output out of published artifacts.
