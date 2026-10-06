# Tested upstream versions

These revisions identify the source used to validate the tutorial commands. A fresh clone follows the latest default branch; use `git checkout <revision>` in the working clone to reproduce this source snapshot. Image tags are separately recorded; tags can be moved by publishers.

| Repository                                                                  | Git revision                               | npm version (when used) |
| --------------------------------------------------------------------------- | ------------------------------------------ | ----------------------- |
| [hw-agent-scaffold](https://github.com/zesun33/hw-agent-scaffold)           | `28819f586ffc7137f9b877cd753f027ad87cefa6` | 0.1.2                   |
| [mcp-rtl-review](https://github.com/zesun33/mcp-rtl-review)                 | `ce5eaac7befabdab4cecd9b91d09f4b67807318c` | 0.2.2                   |
| [mcp-verilog](https://github.com/zesun33/mcp-verilog)                       | `75c5300e12e2eb4e6109472896a719bb79a23fe3` | 0.2.1                   |
| [mcp-yosys](https://github.com/zesun33/mcp-yosys)                           | `53c85ecbdc6b93675bad5210723b558c0450bb82` | 0.2.1                   |
| [gh-actions-for-hw](https://github.com/zesun33/gh-actions-for-hw)           | `1846cbc2b09615f5862839cee67e668b0a67a10b` | not used                |
| [cuda-gemm-optimization](https://github.com/zesun33/cuda-gemm-optimization) | `a6ca716dfa394cdf7b536db73307effc0cff10f9` | not used                |
| [kernel-forge](https://github.com/zesun33/kernel-forge)                     | `3495314c9f03d0bcafd31e8a6c3976bb1b2af2ef` | not used                |
| [lif-spiking-core](https://github.com/zesun33/lif-spiking-core)             | `da00cc99038efab0cabdd1fdd2f76e7413da2125` | not used                |

The optional OpenMP command check used `parallel-computing-lab` revision `55e0aa549922c932c17fbe8e3e1cda8ca69b41e4`.

Hardware examples use `ghcr.io/zesun33/verilog:v0.2.0`; the MCP synthesis stage uses `ghcr.io/zesun33/asic:v0.2.0`. GPU examples select CUDA-visible ordinal 0 after exposing the locally allocated host GPU; the validation record names that allocation.
