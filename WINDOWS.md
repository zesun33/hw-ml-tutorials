# Learn on Windows, one step at a time

[Tutorial home](README.md) · [Resource library](resources/README.md) · [GCD specification](courses/university-asic/01-gcd-specification.md)

The current shell scripts use a Linux environment. Our recommended Windows route is Ubuntu under WSL 2. We start with reading, arithmetic, and Python checks; EDA containers, Node/npm, and GPU tooling are later steps. This guide was checked against [Microsoft's WSL installation instructions](https://learn.microsoft.com/en-us/windows/wsl/install) on 2026-10-08. This particular Windows machine has not yet been tested.

Each step has a stopping point. Run one step, share the output, and understand it before continuing. Commands labeled **PowerShell** run in Windows; commands labeled **Ubuntu** run inside WSL.

## 1. Inspect the Windows setup

In **PowerShell**, run:

```powershell
wsl --list --verbose
```

An installed Ubuntu distribution with `VERSION` equal to `2` is the desired starting point. If Ubuntu is stopped, that is normal; opening it starts it. If WSL is unavailable, no distributions are installed, or the listed version is `1`, share that output before choosing the next setup action. Also state whether you use Windows 10 or 11.

**Stop here for our first check together.** This command inspects setup; it is not a request to install the entire tool stack.

## 2. Install Ubuntu only if needed

If WSL/Ubuntu is absent and your Windows version supports Microsoft's installation command, open **PowerShell as administrator** and run:

```powershell
wsl --install -d Ubuntu
```

Restart if prompted. Open Ubuntu from the Start menu and create its Linux username/password. Password characters are not displayed while typing. Then check `wsl --list --verbose` again in PowerShell. New distributions installed by this command default to WSL 2.

If Ubuntu already exists, use that installation. If it uses WSL 1, review its existing files and discuss conversion before changing it. On older Windows builds, follow Microsoft's linked manual-install instructions. Read the actual setup error before making further changes.

## 3. Check the two tools needed now

In the **Ubuntu** terminal, run:

```bash
git --version
python3 --version
```

If either is missing, install the missing packages in Ubuntu. For a setup missing both:

```bash
sudo apt update
sudo apt install git python3
```

These tools let us fetch the learning files and check documentation. A simulator, container runtime, and GPU are not prerequisites for the first specification discussion.

## 4. Get the tutorial repository

For a **new** Ubuntu checkout:

```bash
mkdir -p ~/projects
cd ~/projects
git clone https://github.com/zesun33/hw-ml-tutorials.git
cd hw-ml-tutorials
```

Keep this Linux-tool checkout in the WSL filesystem, for example `~/projects`, following [Microsoft's filesystem guidance](https://learn.microsoft.com/en-us/windows/wsl/filesystems). Your existing Windows checkout can stay where it is; this is another local checkout of the same independent remote repository.

If the destination already exists, inspect it rather than cloning over it. In an existing tutorial checkout:

```bash
git status --short
git branch --show-current
git remote get-url origin
```

When the tree is clean, the branch is `main`, and origin is the tutorial repository above, update it with:

```bash
git pull --ff-only origin main
```

If there are local edits, another branch, or divergence, preserve the work and share the output before proceeding. We do not discard work to make a pull succeed.

If you already have the full `personal-projects` portfolio checkout, the tutorial may be at `personal-projects/hw-ml-tutorials`. The parent and child have independent histories: pulling the parent does not update this child. For all-repository synchronization, follow the parent's [sync guide](https://github.com/zesun33/personal-projects/blob/main/SYNC.md) and inspect its dry run first. You can also clone just this tutorial without cloning every tool repository.

## 5. Run one small check

From the tutorial directory in **Ubuntu**:

```bash
python3 scripts/check_docs.py
```

Expected output starts with `PASS:` and reports documentation files and local links. This checks the checkout's local documentation paths, not external websites or hardware functionality.

Read `courses/university-asic/01-gcd-specification.md` in your editor, or open the [same lesson on GitHub](https://github.com/zesun33/hw-ml-tutorials/blob/main/courses/university-asic/01-gcd-specification.md). An editor can be configured later; browser reading is enough now.

## 6. Begin learning together

Our first problem is the GCD of two positive integers. The lesson shows `48,18 → 30,18 → 12,18 → 12,6 → 6,6`, giving result `6`.

Predict the subtraction sequence for `35,14` and explain why a zero operand needs different handling. Then run `./scripts/lab.sh gcd --models` from the tutorial root inside WSL. Follow the [first executable exercise](courses/university-asic/02-run-the-bench.md) and add notes to the [learning log](resources/LEARNING_LOG.md).

## Later runtime setup

For simulation and MCP lessons, select and verify one container runtime, then install the lesson's specific dependencies. The generated lesson-1 Makefile uses Podman; lesson-2 fixtures and the lesson-3 MCP runner also support Docker. Commands are not interchangeable in every generated project. We will check that chosen path before downloading large images.

GPU exercises need their own compatible device/runtime checks. ASIC macro/PDK work has separate library requirements. Neither is part of the initial Windows setup steps above.
