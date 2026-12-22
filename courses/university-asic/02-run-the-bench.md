# 02 — From an arithmetic prediction to a checked handshake

[Course path](README.md) · [GCD contract](01-gcd-specification.md) · [Learning log](../../resources/LEARNING_LOG.md)

## Predict first

Write down the subtraction trace for (35,14), what happens for equal inputs and why the domain excludes zero. Decide whether a stalled response counts as extra arithmetic work. Sketch a timing diagram covering acceptance, changed inputs, an output stall and reset.

From the `hw-ml-tutorials` root, use Python 3.9 or later.

```bash
python3 -B courses/university-asic/gcd/model.py --trace 35 14
./scripts/lab.sh gcd --models
```

The [reference](gcd/model.py) uses the standard library GCD as the result oracle. A separate subtraction trace estimates work and must terminate at that same result. The 362 cases include all 225 positive 4-bit pairs, nine directed cases and 128 seeded inputs. The model rejects zero and values outside 12 bits.

## Count the right edges

On every subtraction, the larger working value strictly decreases and both remain positive. At most 4094 subtractions are possible. (4095,1) reaches this bound. This version performs one subtraction per compute edge. Let E be the rising edge accepting the request and S the subtraction count.

| Observation | Requirement for this lab |
|---|---|
| Visible age 0 | Immediately after E, before the next rising edge |
| Visible result | After E+S through E+S+2, inclusive. The two extra edges allow control overhead. |
| Worst-case response deadline | Age 4096. The monitor checks the specific input's deadline even while the consumer stalls. |
| Response transfer | Earliest one edge after visibility. Additional consumer stalls may be arbitrarily long. |
| Capacity | One outstanding. Keep request ready low through the response transfer edge. Return to accepting within eight idle wait cycles. |

These bounds describe the subtractive implementation exercise. A different algorithm needs its own timing specification. The monitor samples away from rising edges and leaves idle result bits unconstrained.

## Check the checker

Use Bash with Podman or Docker. The runner defaults to Podman and `ghcr.io/zesun33/verilog:v0.2.0`. Set `CONTAINER_RUNTIME=docker` for Docker, or `CONTAINER_RUNTIME=local` on a Linux host with Icarus Verilog, `vvp` and GNU `timeout`.

```bash
./scripts/lab.sh gcd --bench
```

The [testbench](contract_tb.sv) reads a reference answer and age bounds per input. Its test-only replay returns recorded answers without computing GCD. Inspect one successful transaction and the seven expected failures. The injected faults change an answer, corrupt a held answer, suppress completion, accept overlapping work, ignore reset, duplicate a response or complete early. The [runner](run-bench.sh) checks the exact failing assertion and rejects an early simulator exit.

The same bench drives your design with changing inactive inputs, a second request held through backpressure, idle gaps, repeated requests, consumer stalls of up to 11 edges, reset during computation and reset while a response is held. The reset cases replay the first vector, discard it and wait for stray outputs before checking the full suite.

## Write the first RTL yourself

1. Choose your registers and draw states and transitions. Which signals must stay unchanged on a stall? When can a new pair overwrite the working values?
2. Edit [gcd_core.sv](gcd/gcd_core.sv) by hand. Replace the pending marker with your implementation. Run the command below. An untouched starter deliberately exits with `STUDENT_RTL_PENDING`.
3. Inspect the failing vector and waveform before changing code. Once green, make one deliberate mistake in a copy, such as dropping the most significant bit. Record the failing assertion and the restored result. A monitor self-test alone cannot complete this step.

```bash
./scripts/lab.sh gcd --rtl
```

Each RTL run saves the exact single-file submission, inputs, simulation log and available VCD under a fresh `work/gcd/manual/run-*` directory. Any helper modules must be in the same source file. The pass line includes completion count, maximum age and total response stall edges. A missing pass line fails even for a clean simulator exit.

## Compare with an agent after the manual attempt

Preserve your prediction, original RTL and first failing waveform. Ask the agent to identify the first mismatching edge, suggest one fix and name a test that distinguishes it. Review the change in a separate copy. Use the same vectors, image, clock and constraints. For example, when a separate `work/agent-gcd.sv` exists, run the following command.

```bash
./scripts/lab.sh gcd --rtl work/agent-gcd.sv agent
```

Compare the two runs in the [learning log](../../resources/LEARNING_LOG.md). Capture an MCP-assisted review and simulation separately using the [MCP lesson](../../lessons/03-mcp-workflow.md). Explain which error you could locate unaided and how the agent's explanation changed your understanding.

## Beyond simulation

State and check three properties before synthesis. A stalled response must stay valid and stable. There must be at most one outstanding transaction. Under the positive-input assumption, each accepted request must become visible within 4096 compute edges unless canceled. Separate this from eventual transfer, which requires a consumer fairness assumption. Inspect each property's reset and reachability conditions, then keep the proof scope and any counterexample trace.

For an implementation comparison, record source revision, top, liberty and process corner, target clock, IO delays and exact commands. Check inferred latches, register count, mapped area and setup/hold slack. Recheck after placement and routing. Record unconstrained paths and any changed clock target explicitly. None of these results follows from a successful replay.

[Continue to the accelerator](03-accelerators.md)
