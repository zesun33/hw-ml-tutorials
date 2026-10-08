# 01 — Understand and specify a GCD core

[Course path](README.md) · [Original Berkeley GCD lab](https://eecs151.org/asic/lab2/docs/pg5-gcd-and-coprocessor/) · [Original chip lab](https://eecs151.org/asic/lab5/docs/pg1-lab/)

**Goal:** define a small accelerator's arithmetic and communication before writing RTL. This specification is our teaching adaptation, not a completed university-lab solution. No EDA runtime is needed for this first discussion.

## What does the hardware calculate?

The greatest common divisor of two positive integers is the largest integer that divides both without a remainder. Hardware can repeatedly subtract the smaller working value from the larger until both are equal.

For `A=48`, `B=18`:

| Step | Working A | Working B | Action |
|---|---|---|---|
| Start | 48 | 18 | Load operands |
| 1 | 30 | 18 | A ← A − B |
| 2 | 12 | 18 | A ← A − B |
| 3 | 12 | 6 | B ← B − A |
| 4 | 6 | 6 | A ← A − B; the values now match |
| Finish | 6 | 6 | Return 6 |

These are four subtraction steps, not a statement about total hardware latency. Loading, detecting completion, and output handshaking depend on the FSM we will design.

**Predict before our next implementation step:** starting from `A=35`, `B=14`, what pair follows each subtraction, and what result should the core return? What would go wrong if one input were zero in this algorithm?

## Our initial input/output contract

| Item | Requirement we will implement |
|---|---|
| Arithmetic | Unsigned 12-bit positive inputs, each in 1…4095; output is their GCD |
| Clock/reset | Rising-edge clock; synchronous active-high reset takes priority over transfers |
| Request | `req_valid`, `req_ready`, `a[11:0]`, `b[11:0]`; accept only on a rising edge where valid and ready are both high and reset is low |
| Input stability | Producer holds valid and operands until accepted; no dependence on operands after acceptance |
| Response | `resp_valid`, `resp_ready`, `gcd[11:0]`; consume only on a rising edge where valid and ready are both high and reset is low |
| Output stability | Hold response valid and result while the consumer stalls |
| Capacity | One accepted request at a time; no FIFO or overlap in the first version |
| Completion | Return one result for each accepted in-domain request unless reset cancels it; response transfer also needs the consumer to become ready |
| Reset behavior | Discard in-flight work and any held response; return to idle with response invalid after the reset edge |
| Zero operands | Outside this first version's input domain; tests reject them rather than expecting a defined hardware result |

Signal names and synchronous reset are our choices. They are not claimed to be drop-in-compatible with Berkeley's supplied modules. Width and positive-input scope align with the small chip exercise; buffering and padframe are future extensions.

The result is meaningful when `resp_valid` is high. We will not constrain the result bus during idle merely to make a waveform look tidy. With positive inputs, subtracting only when one operand is strictly larger keeps both working values positive and eventually reaches equality.

## Cases our later tests must cover

| Inputs | Expected result | Reason |
|---|---|---|
| 48, 18 | 6 | Both subtraction branches |
| 18, 48 | 6 | Swapped input order |
| 13, 7 | 1 | Coprime inputs |
| 7, 7 | 7 | Already equal; no subtraction needed |
| 2048, 2048 | 2048 | Most significant bit set |
| 4095, 1 | 1 | Long subtraction sequence at the input limit |

Also test input idle cycles, a held response under backpressure, changed input buses after acceptance, repeated transactions, reset during computation, and reset while holding a response. A timeout must allow the documented arithmetic worst case plus the chosen FSM overhead; a convenient short timeout is not a correctness specification.

## Next small step

After discussing the prediction, write an independent Python reference with input-domain checks. Then decide on the working registers and FSM, create the tests, and implement RTL. Save the observed results in the [learning log](../../resources/LEARNING_LOG.md). Only after those checks pass do we move to formal properties and synthesis.
