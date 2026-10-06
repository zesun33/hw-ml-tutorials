# 4. Catch RTL regressions in GitHub

**Use case:** A collaborator changes RTL and you need a check before merging. **Result:** a repeatable simulator job that fails when the testbench reports incorrect behavior.

## 1. Start with the local gate

```bash
./scripts/verify.sh
```

Do this before copying the workflow. The good test must pass, and the deliberate broken fixture must fail with `EVENT_COUNT_MISMATCH`.

## 2. Inspect this repository's working workflow

Read [verify.yml](../.github/workflows/verify.yml). It installs the MCP client with `npm ci`, pulls the pinned Verilog and ASIC images before timed tool calls, runs the functional positive/negative tests in Docker, then runs the MCP flow. The artifact contains the JSON reports and the expected negative-test log. It needs no GPU and no LLM account.

When you create your own GitHub repository, copy your RTL, testbench, and gate together. A workflow using files absent from its checkout cannot run the check.

## 3. Use a reusable simulation action in another project

For a repository containing this example's `examples/event-counter/` files, create `.github/workflows/simulation.yml`:

```yaml
name: Event counter simulation
on: [push, pull_request]
permissions:
  contents: read
jobs:
  sim:
    runs-on: ubuntu-latest
    timeout-minutes: 10
    steps:
      - uses: actions/checkout@v4
      - name: Run functional test
        uses: zesun33/gh-actions-for-hw/verilog-simulate@1846cbc2b09615f5862839cee67e668b0a67a10b
        with:
          files: examples/event-counter/rtl/event_counter.v examples/event-counter/tb/event_counter_tb.v
          top-module: event_counter_tb
          image: ghcr.io/zesun33/verilog:v0.2.0
```

This pins the action source and image tag tested with the portfolio. Adapt the file paths and top-module name to your project. Image tags can still be moved by their publisher; use an image digest when you need stronger reproducibility.

## 4. Check both outcomes

Run the good source on a branch. Then, on a separate experiment branch, substitute `broken_counter.v` in the workflow. The negative run should fail at the functional assertion. Restore the good source before merging. Do not use `continue-on-error` for the required functional gate.

Read the specific job and commit SHA. A green workflow from an older commit does not verify the latest change. Consider a required branch check once your workflow is stable.

## 5. Add stages when the project needs them

Add RTL review and generic synthesis after simulation. Physical design requires clock constraints, a mapped netlist, and technology files; it is a separate engineering step, not an automatic result of a simulator badge. The [hardware-actions README](https://github.com/zesun33/gh-actions-for-hw) documents those inputs.

## Troubleshooting

Check checkout paths if sources are missing; inspect the container pull if tools never start. For a timeout, inspect whether `$finish` can be reached and keep a testbench timeout. GitHub permissions or disabled Actions are account/repository settings; they are separate from RTL correctness.
