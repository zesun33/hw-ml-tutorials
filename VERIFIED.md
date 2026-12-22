# Executed validation

## University ASIC exercises

Checked on 2026-12-22 with Python 3.9, Podman and Icarus Verilog 12.0 in `ghcr.io/zesun33/verilog:v0.2.0`. Commands ran from clean temporary copies of the three local teaching checkouts. The [course guide](courses/university-asic/README.md) explains the required companion paths.

| Command from the tutorial root | Observed scope |
|---|---|
| `./scripts/verify.sh --models` | Local documentation links, GCD and RV32I subset software checks passed |
| `./scripts/verify.sh` | GCD and retirement monitor controls passed alongside the positive and intentionally broken event counters |
| `./scripts/verify.sh --course` | Five monitor configurations detected all 35 injected errors. GCD replay covered 362 cases at both permitted timing bounds, with maximum ages 4094 and 4096. Each INT4 variant replayed 399 transactions, the 2×2 array replayed 144 and the processor replayed 22 commits. |
| `../cim-bit-serial-pe/scripts/verify.sh --bench` | Signed bit planes agreed with independent multiplication. Both serial and parallel monitor controls passed. |
| `../tiny-tpu-systolic-array/scripts/verify.sh --bench` | Direct multiplication and forwarding models agreed for 2×2, 4×4 and 8×8. The 2×2 monitor controls passed. |
| `./scripts/lab.sh LAB --rtl` for each of `gcd serial parallel array rv32` | All five interface-only starters failed at the deliberate `STUDENT_RTL_PENDING` marker. |

The monitor checks replay known values from a file. Their ages and stall counts describe test traffic. The learner still supplies the first functional RTL. No student hardware, proof, synthesis or physical implementation is claimed here.

## Earlier tutorial examples

Executed locally on 2026-10-06. Commands below establish the stated scopes; exercises and variations not listed remain instructions to try, not claimed completed work. See VERSIONS.md for upstream revisions.

| Lesson/check                 | Executed                                                                                                                   | Result and scope                                                                                                |
| ---------------------------- | -------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------- |
| First simulation             | Published scaffold 0.1.2, `make sim`                                                                                       | PASS; generated counter checks first increment and wrap                                                         |
| Scaffold negative case       | Change increment to 2 in isolated working copy                                                                             | Expected first-tick assertion fails; original source restored                                                   |
| Event counter                | `./scripts/verify.sh` with Verilog image v0.2.0                                                                            | PASS; idle, accepted events, modulo-16 wrap, reset and restart; broken source fails at `EVENT_COUNT_MISMATCH`   |
| MCP workflow                 | `npm ci`, `npm run mcp` with published pinned servers                                                                      | PASS; assignment bug detected, clean review, functional simulation, no latches, positive generic cell count     |
| Hardware CI example          | Workflow/input paths inspected; local checks plus GitHub-hosted functional and MCP checks                                  | PASS on [initial publication run](https://github.com/zesun33/hw-ml-tutorials/actions/runs/37545287004); hardware-container coverage only |
| CUDA GEMM                    | Fresh source clone; upstream verification; 17x31x23, 128x128x128, 256x256x256 cases; fresh report and recorded-data replot | All four implementations valid; scalar/rectangular/odd/square correctness suite and invalid-argument cases pass |
| Kernel Forge                 | Fresh clone; doctor, vector-add bench/profile, naive/tiled 128-cubed matrix benchmarks                                     | All benchmark `valid` flags true; timings measured, Roofline ceilings modeled                                   |
| LIF model                    | Exact Python snippet from lesson 7                                                                                         | PASS; pipeline latency, threshold crossing, and two refractory steps in software reference only                 |
| OpenMP exercise              | Fresh clone; `make openmp`; hello example with one/four requested threads                                                  | Both commands run; commented parallel region remains an exercise                                                |
| Documentation                | `python3 scripts/check_docs.py`                                                                                            | Lesson/file links resolve without special hardware                                                              |
| Tutorial client dependencies | `npm audit --omit=dev --audit-level=high`                                                                                  | Zero reported vulnerabilities for the tutorial's installed dependency tree                                      |

The GitHub-hosted run above tested tutorial revision `5531a2f77a2032a29bc35d341be124c3d859e33b` on 2026-10-06. It installed the client dependencies, checked both the passing and deliberately broken counter, executed the MCP workflow, and uploaded reports. It did not execute GPU benchmarks or the LIF model lesson.

A [later cold-start run](https://github.com/zesun33/hw-ml-tutorials/actions/runs/37545606907) timed out while downloading the ASIC image inside tool execution. Its saved report had `success=false`; an empty latch list did not establish that analysis succeeded. The workflow now pulls both pinned images before tool calls, and the client requires a successful latch check before inspecting its result. Consult the latest Actions run for the current revision's status.

## GPU environment and raw evidence

GPU checks exposed allocated host GPU 4 as CUDA-visible ordinal 0: NVIDIA RTX A5000, compute capability `sm_86`, CUDA compiler 12.5. Saved GEMM metadata includes library/runtime/driver versions, input shapes, source/binary hashes, raw launch samples, Git state, and the host-GPU snapshot. Other GPUs had active work; these results are one run, not universal performance guarantees. The raw `git_dirty: true` reflects generated, untracked tutorial result directories in the working clone; the measured CUDA source is unchanged from the recorded upstream revision and its SHA-256 was verified.

The committed [raw GEMM sample](results/2026-10-06-rtx-a5000/results.json), [CSV summary](results/2026-10-06-rtx-a5000/summary.csv), and [chart](results/2026-10-06-rtx-a5000/comparison.png) use median CUDA-event latency, excluding allocation, CPU checks, and host transfer. FP32 cuBLAS uses pedantic math with TF32 disabled. The numerical comparison and the source hashes define the experiment; it is not full-request inference latency.

MCP reports, waveforms, negative logs, and additional GPU results remain under ignored `work/` for inspection. A model test is not an RTL regression; a generic netlist is not routed area/timing; a workflow example is not silicon qualification.
