# 1. Your first passing hardware simulation

**Use case:** Before putting a counter inside a larger design, check reset, increment, and wrap behavior. **Result:** a passing self-checking testbench and a waveform. Allow about 15–30 minutes for a first attempt, plus image downloads.

## 1. Check your tools

From the tutorial repository root:

```bash
node --version
npm --version
podman --version
npx -y @zesun33/create-hw-agent@0.1.2 doctor
```

The doctor lists available tooling and suggested images. It does not execute an RTL test or install Podman. Install Podman using your OS's supported package route if unavailable. The generated Makefile specifically uses Podman; the standalone fixture in lesson 2 also supports Docker.

## 2. Generate a project you own

```bash
mkdir -p work
npx -y @zesun33/create-hw-agent@0.1.2 work/my-counter
cd work/my-counter
```

The scaffolder refuses an existing nonempty destination. Choose a new name if you already have a project there. Read `rtl/counter.v`, `tb/counter_tb.v`, and `Makefile`. The 4-bit counter counts clock edges; after 15 it returns to 0. That is modulo-16 arithmetic, not an unlimited event log.

## 3. Run the actual check

```bash
make sim
```

The first run may download the Verilog image. Expected output includes `PASS`; the shell command must also exit with status zero. The testbench checks the first increment and wraparound. A `.vcd` waveform is written in the generated directory. Open it in a VCD viewer if you want to inspect `clk`, `rst`, and `count`.

The test samples after register updates. Sampling at a clock edge without considering nonblocking assignment timing can make a correct design appear wrong.

## 4. Learn from a deliberate failure

In this generated project only, change `count + 4'd1` to `count + 4'd2` in `rtl/counter.v`, then run `make sim` again. The first-tick assertion should fail with an expected-versus-actual message and a nonzero exit. Restore the increment to 1 and rerun.

This shows why a simulator finishing is not sufficient: an assertion must check the intended behavior. Do not suppress the error with `|| true` or treat a VCD file as proof of correctness.

## 5. Decide what comes next

The generated `.cursor/mcp.json` configures nine MCP servers. A server is a process waiting for a client, so running its npx command alone is not an interactive hardware tool. You can use the generated config in a compatible client, or use the small SDK client in [lesson 3](03-mcp-workflow.md).

For a sensor-like event counter, follow [lesson 2](02-event-counter.md). A clock counter alone cannot distinguish real events from idle cycles.

## Troubleshooting

| Symptom                     | Check                                  | Next action                                                             |
| --------------------------- | -------------------------------------- | ----------------------------------------------------------------------- |
| `podman: command not found` | Container runtime installation         | Install and test Podman before rerunning                                |
| Image cannot be pulled      | Network, GHCR reachability, disk space | Try `podman pull ghcr.io/zesun33/verilog:latest` and inspect its error  |
| Compile error               | Source path and Verilog syntax         | Read the first compiler error before the downstream messages            |
| Assertion fails             | Reset, increment, test sampling        | Compare expected and actual values; restore the deliberate modification |

**Scope:** This is simulation of a small digital block. It is not FPGA programming, timing closure, or fabrication validation.
