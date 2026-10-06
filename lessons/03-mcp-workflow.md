# 3. Review, simulate, and synthesize through an MCP client

**Use case:** A client or coding agent needs repeatable EDA results, with machine-readable reports. **Result:** the event counter is reviewed, functionally checked, checked for latches, and synthesized. A deliberately blocking sequential assignment is detected.

## 1. Prepare the runtime

From the tutorial root:

```bash
npm ci
podman pull ghcr.io/zesun33/verilog:v0.2.0
podman pull ghcr.io/zesun33/asic:v0.2.0
```

The ASIC image is a substantial download. Pull it before calling tools: an automatic first download can consume the tool's execution timeout. No PDK is needed for this generic synthesis example. Node 20+ and npm are required. Docker users can pull the same image names with Docker and set `CONTAINER_RUNTIME=docker` on the runner.

## 2. Understand a request

The workflow calls `rtl_review` with arguments shaped like this:

```json
{
  "verilog_sources": ["examples/event-counter/rtl/event_counter.v"],
  "top_module": "event_counter",
  "cwd": "/absolute/path/to/hw-ml-tutorials"
}
```

Use your actual absolute root path. Relative source files are resolved inside that workspace; the container mounts it as `/workspace`. Put both RTL and testbench inside the mount. A host file elsewhere will not become available just because you pass its path.

The [small client](../scripts/mcp_flow.mjs) uses the MCP SDK to initialize the connection and send tool requests. `npm ci` installs the client dependency from the lockfile; its transports launch pinned server versions through npx. Tool errors and failed assertions cause a nonzero exit.

## 3. Execute the workflow

```bash
npm run mcp
# Docker alternative:
CONTAINER_RUNTIME=docker npm run mcp
```

You should see PASS messages for review, simulation, and synthesis, plus eight reports under `work/mcp/`. Toolchain probes run before design operations. Read the reports rather than interpreting the client's PASS line as a complete hardware verdict.

## 4. Interpret the reports one by one

| Report                         | What to inspect                       | Why it matters                                                 |
| ------------------------------ | ------------------------------------- | -------------------------------------------------------------- |
| `01-review-toolchain.json`     | Runtime and Verilator version         | Establish which backend actually ran                           |
| `02-blocking-review.json`      | `passed=false`, `SEQ_BLOCKING_ASSIGN` | Detect the `=` assignments in the teaching fixture             |
| `03-clean-review.json`         | `passed=true`, violations             | Check assignment/reset/width rules on the good design          |
| `04-simulation-toolchain.json` | Compiler/simulator availability       | Check runtime prerequisites before interpreting a test failure |
| `05-simulation.json`           | `success`, `stdout`, exit diagnostics | Establish that the functional assertions ran                   |
| `06-synthesis-toolchain.json`  | Yosys availability/version            | Identify the synthesis toolchain                               |
| `07-latches.json`              | `success=true`, `hasLatches=false`    | Establish that the check ran, then inspect latch inference      |
| `08-synthesis.json`            | `success`, cell statistics            | Confirm that generic logic was produced                        |

The exact score, cell count, diagnostics, and timings depend on the tool version. The script checks behavior and positive cell count, not a fixed count copied from an earlier transcript.

## 5. Compare what each stage proves

The blocking-assignment fixture illustrates a static coding rule. The always-counting fixture in lesson 2 illustrates a functional error. Both compile; different checks catch different problems. Generic cell statistics are not routed area, delay, power, or an ASIC signoff result.

In a compatible coding-agent client, ask: “Review this counter, explain any assignment/reset violations, then simulate its testbench and synthesize only if the functional checks pass. Report the source files, tool versions, and each gate separately.” Use the tool names and workspace arguments from the reports. The tutorial SDK runner is deterministic and does not need an LLM account.

## Troubleshooting

If npx appears to wait indefinitely when run alone, it may be the expected stdio server waiting for a client. Use `npm run mcp` or a configured MCP client. If a toolchain probe fails, fix the runtime/image first. If a result is marked `isError`, inspect its message; do not parse it as successful design data. To try newer images, set `VERILOG_IMAGE` and `ASIC_IMAGE`, then save their tags and rerun all stages.

Next: move the functional gate into [GitHub CI](04-hardware-ci.md).
