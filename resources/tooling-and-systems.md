# MCP, environments, Rust, and presentation resources

[Library index](README.md) · [Learning log](LEARNING_LOG.md)

Source review date: **2026-10-08**. These references support how we build, test, share, and understand projects across the portfolio.

## MCP and agent workflows

Projects: the nine `mcp-*` repositories, `hw-agent-scaffold`, `hw-agent-skills`, `hw-agent-tooling`, and `agentic-asic`. Choose the EDA subject from [hardware resources](hardware.md) as well as learning the transport/API.

| Resource | Type | Purpose |
|---|---|---|
| [Build an MCP server](https://modelcontextprotocol.io/docs/develop/build-server) | Official tutorial | Tool registration, request handling, and client connection. Use our SDK version when adapting examples. |
| [TypeScript SDK](https://github.com/modelcontextprotocol/typescript-sdk) | Official source | Server/client implementation and examples. Match major-version documentation to each repository's dependency. |
| [MCP Inspector documentation](https://modelcontextprotocol.io/docs/tools/inspector) | Official reference | Inspect exposed tools and issue requests before debugging a larger agent workflow. |
| [MCP Inspector source](https://github.com/modelcontextprotocol/inspector) | Official source | Standalone inspection/test tooling. |

**First exercise:** use [our MCP lesson](../lessons/03-mcp-workflow.md), inspect one toolchain probe and one known failing RTL request, and explain the structured result. Starting a stdio server with `npx` makes it wait for a client; it does not itself run a design. Distinguish transport errors, unavailable tools, failed compilation, and a test detecting a design bug.

**Next:** trace one `agentic-asic` stage from input files to a tool request and report. Engineering rubrics guide decisions; they do not establish simulation correctness or replace result inspection.

## Containers, CI, releases, and Git

Projects: `eda-docker-images`, `eda-devcontainer`, `gh-actions-for-hw`, plus packaging/release workflows in the tool repositories.

| Resource | Type | Purpose |
|---|---|---|
| [Docker getting started](https://docs.docker.com/get-started/) | Official tutorial | Images, containers, mounts, and repeatable execution. Our existing lessons also support Podman; select commands for the actual runtime. |
| [Development Containers specification](https://containers.dev/) | Official reference | Understand what the editor container configuration provides and how it uses an image. |
| [GitHub Actions tutorials](https://docs.github.com/en/actions/tutorials) | Official tutorials | Workflow triggers, jobs, dependency setup, tests, and artifacts. |
| [npm trusted publishing](https://docs.npmjs.com/trusted-publishers/) | Official reference | Release authentication and publisher configuration. Reading it does not change package/account settings or publish a release. |
| [MIT Missing Semester: Git](https://missing.csail.mit.edu/2020/version-control/) | Course/reference | Histories, branches, remotes, and exercises. This is the archived 2020 lesson. |

**First exercise:** follow [our hardware CI lesson](../lessons/04-hardware-ci.md). Run a correct fixture and a known broken fixture locally, then make CI fail for the intended reason and retain the report. Pre-pull large images before timed EDA requests; pin dependencies, and inspect tool success fields as well as workflow exit status.

**Git exercise:** explain why pulling the parent portfolio catalog does not update child repository histories. Inspect local/remote state and proposed synchronization before modifying checkouts. Follow the parent's [sync guide](https://github.com/zesun33/personal-projects/blob/main/SYNC.md).

## Rust systems

Project: `rust-systems-track`; its public files describe a curriculum while fundamentals remain private and later systems projects are planned.

| Resource | Type | Purpose |
|---|---|---|
| [The Rust Programming Language](https://doc.rust-lang.org/book/) | Official book | Ownership, borrowing, types, error handling, modules, testing, and concurrency. |
| [Rustlings](https://rustlings.rust-lang.org/) | Official exercises | Small exercises alongside the Book. |
| [Rustlings source](https://github.com/rust-lang/rustlings) | Official source | Inspect exercise structure and version-specific setup. |

**Sequence:** follow the existing private fundamentals plan first. Then implement an owned matrix buffer and a checked dot product; later, port a LIF/AER golden model while preserving arithmetic and timing conventions. Use CPU reference checks before making a parallel-performance or hardware-equivalence claim.

## Portfolio and teaching

Projects: `hw-ml-tutorials`, `hw-agent-tooling`, and the personal website outside the catalog.

| Resource | Type | Purpose |
|---|---|---|
| [MDN Learn web development](https://developer.mozilla.org/en-US/docs/Learn_web_development) | Reference/tutorials | HTML/CSS and website foundations for presenting projects accessibly. |
| [GitHub Pages documentation](https://docs.github.com/en/pages) | Hosting reference | Relevant if a tutorial or site uses GitHub Pages; the current website's hosting choice must be checked before applying it. |
| [Our lesson template](../lessons/TEMPLATE.md) | Local template | Problem, prerequisites, commands, expected outcome, failure case, troubleshooting, and limitations. |
| [Our verified examples](../VERIFIED.md) | Local evidence | Separate actual executed results from course links and future ideas. |

**First exercise:** explain one project in a page containing purpose, intended user, input/output example, prerequisites, an actual result, and a concrete next task. Link its own repository documentation and the relevant shared tutorial. Public learning notes should distinguish a completed implementation, an experiment, a scaffold, and a draft architecture.

Use primary docs for implementation details, university handouts for original learning goals, and GitHub sources for reproducible starting points. Videos and community discussions supplement those sources.
