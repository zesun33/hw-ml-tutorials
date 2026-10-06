# 2. Count sensor events and catch idle-cycle bugs

**Use case:** Count accepted sensor/event pulses inside one clock domain. **Result:** a counter with verified idle, event, reset, and wrap behavior. This small example is also useful as an accepted-packet counter when `event_valid` is the already-computed acceptance pulse.

## 1. Write the contract before running code

| Input/condition                      | Expected output         |
| ------------------------------------ | ----------------------- |
| `rst = 1`                            | Counter becomes zero    |
| Rising clock edge, `event_valid = 0` | Hold the previous count |
| Rising clock edge, `event_valid = 1` | Increment by one        |
| Sixteenth accepted event             | Wrap from 15 to 0       |

`event_valid` must already be synchronous to `clk`. A physical button or asynchronous sensor needs synchronization and possibly debouncing before this block. A bus counter should count `valid && ready`, not `valid` alone, if backpressure is possible.

## 2. Inspect the implementation

Read [event_counter.v](../examples/event-counter/rtl/event_counter.v). Its clocked block uses nonblocking `<=` assignments. Leaving out an `else` in this clocked block means holding register state during idle; it does not imply a combinational latch.

Read [event_counter_tb.v](../examples/event-counter/tb/event_counter_tb.v). The testbench applies inputs at falling edges, checks outputs after the rising-edge update, and maintains an independent integer count modulo 16. A timeout makes a stalled test fail.

## 3. Run the good design

From the tutorial repository root:

```bash
./scripts/simulate.sh good
# Docker alternative:
CONTAINER_RUNTIME=docker ./scripts/simulate.sh good
```

Expected: `PASS: idle, events, modulo-16 wrap, reset, and restart` and exit status zero. The executable and waveform are under ignored `work/`.

## 4. Run the broken design

```bash
./scripts/simulate.sh broken
```

Expected: nonzero exit and `EVENT_COUNT_MISMATCH`. [broken_counter.v](../examples/event-counter/rtl/broken_counter.v) increments on every clock edge, including idle cycles. It compiles successfully; the functional contract catches the mistake.

```bash
./scripts/verify.sh
```

This runner verifies both outcomes. It also checks the negative test's error text, so an unrelated image-download failure does not count as successfully detecting the RTL bug.

## 5. Try three variations

1. **Wider counter:** Change to 8 bits, update the reference modulo from 16 to 256 and the expected slices, extend the stimulus and timeout, then exercise wrap. Changing only RTL leaves the old contract behind.
2. **Saturating count:** Hold at the maximum instead of wrapping. Change the reference model first, then the RTL; add events after saturation to prove it holds.
3. **Packet acceptance:** Derive `event_valid = valid && ready`. Add cycles with `valid=1, ready=0`; those cycles must not increment.

Keep each variation in a new working copy so you can compare behavior. Record what you changed, the command, and the result. These variations are exercises; the shipped fixture implements only the original 4-bit synchronous contract.

## Troubleshooting and limits

If idle fails, inspect the increment enable. If reset fails, inspect polarity and test scheduling. If wrap fails, inspect width and reference arithmetic. A clean static review cannot establish the correct event contract; combine it with this testbench in [lesson 3](03-mcp-workflow.md).
