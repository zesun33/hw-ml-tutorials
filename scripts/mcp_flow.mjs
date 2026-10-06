// A real MCP client: SDK initialization, tool requests, and orderly shutdown.
import assert from "node:assert/strict";
import { mkdir, writeFile } from "node:fs/promises";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { Client } from "@modelcontextprotocol/sdk/client/index.js";
import { StdioClientTransport } from "@modelcontextprotocol/sdk/client/stdio.js";

const root = resolve(dirname(fileURLToPath(import.meta.url)), "..");
const out = resolve(root, "work", "mcp");
await mkdir(out, { recursive: true });
const env = Object.fromEntries(
  Object.entries(process.env).filter(([, value]) => value !== undefined),
);
const runtime = process.env.CONTAINER_RUNTIME || "podman";
Object.assign(env, {
  MCP_RTL_REVIEW_RUNTIME: runtime,
  MCP_VERILOG_RUNTIME: runtime,
  MCP_YOSYS_RUNTIME: runtime,
  MCP_RTL_REVIEW_IMAGE:
    process.env.VERILOG_IMAGE || "ghcr.io/zesun33/verilog:v0.2.0",
  MCP_VERILOG_IMAGE:
    process.env.VERILOG_IMAGE || "ghcr.io/zesun33/verilog:v0.2.0",
  MCP_YOSYS_IMAGE: process.env.ASIC_IMAGE || "ghcr.io/zesun33/asic:v0.2.0",
});
async function withServer(pkg, body) {
  const transport = new StdioClientTransport({
    command: "npx",
    args: ["-y", pkg],
    cwd: root,
    env,
  });
  const client = new Client({ name: "hw-ml-tutorials", version: "0.1.0" });
  try {
    await client.connect(transport);
    await body(client);
  } finally {
    await client.close();
  }
}
async function call(client, name, args, filename) {
  const response = await client.callTool(
    { name, arguments: { cwd: root, ...args } },
    undefined,
    { timeout: 120000 },
  );
  assert(!response.isError, JSON.stringify(response));
  const result = JSON.parse(
    response.content.find((item) => item.type === "text").text,
  );
  await writeFile(
    resolve(out, filename + ".json"),
    JSON.stringify(result, null, 2) + "\n",
  );
  return result;
}
const sources = ["examples/event-counter/rtl/event_counter.v"];
await withServer("@zesun33/mcp-rtl-review@0.2.2", async (client) => {
  await call(client, "rtl_toolchain_info", {}, "01-review-toolchain");
  const bad = await call(
    client,
    "rtl_review",
    {
      verilog_sources: ["examples/event-counter/rtl/blocking_counter.v"],
      top_module: "blocking_counter",
    },
    "02-blocking-review",
  );
  assert.equal(bad.passed, false);
  assert(bad.violations.some((v) => v.ruleId === "SEQ_BLOCKING_ASSIGN"));
  const good = await call(
    client,
    "rtl_review",
    { verilog_sources: sources, top_module: "event_counter" },
    "03-clean-review",
  );
  assert.equal(good.passed, true);
  console.log("PASS: blocking assignment caught; clean review passes");
});
await withServer("@zesun33/mcp-verilog@0.2.1", async (client) => {
  await call(client, "verilog_toolchain_info", {}, "04-simulation-toolchain");
  const sim = await call(
    client,
    "verilog_simulate",
    {
      files: [...sources, "examples/event-counter/tb/event_counter_tb.v"],
      top_module: "event_counter_tb",
    },
    "05-simulation",
  );
  assert.equal(sim.success, true);
  assert.match(sim.stdout, /PASS: idle/);
  console.log("PASS: MCP simulation reaches the functional assertions");
});
await withServer("@zesun33/mcp-yosys@0.2.1", async (client) => {
  await call(client, "yosys_toolchain_info", {}, "06-synthesis-toolchain");
  const latch = await call(
    client,
    "yosys_check_latch",
    { verilog_sources: sources, top_module: "event_counter" },
    "07-latches",
  );
  assert.equal(latch.success, true, JSON.stringify(latch));
  assert.equal(latch.hasLatches, false);
  const synth = await call(
    client,
    "yosys_synthesize",
    {
      verilog_sources: sources,
      top_module: "event_counter",
      target: "generic",
    },
    "08-synthesis",
  );
  assert.equal(synth.success, true, JSON.stringify(synth));
  assert((synth.cellCount ?? synth.design?.num_cells) > 0);
  console.log("PASS: no inferred latches; generic synthesis returns cells");
});
console.log(
  "Reports saved under work/mcp. No gate count is a timing or silicon verdict.",
);
