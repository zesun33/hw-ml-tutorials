# 7. Trace a spiking tile before editing its RTL

**Use case:** Understand synaptic integration, pipeline latency, threshold crossing, and refractory suppression before changing a neuromorphic design. **Result:** a small Python reference-model trace with concrete assertions.

## 1. Clone the implementation

From the tutorial root:

```bash
mkdir -p work
git clone https://github.com/zesun33/lif-spiking-core.git work/lif-spiking-core
cd work/lif-spiking-core
```

Read `ARCHITECTURE.md`, `tests/golden_lif_model.py`, and `VERIFICATION.md`. The Python example below needs no simulator or third-party packages.

## 2. Drive a small deterministic case

```bash
python3 - <<'PY'
import sys
sys.path.insert(0, 'tests')
from golden_lif_model import GoldenLifTile

model = GoldenLifTile(v_threshold=100, leak_shift=3, refractory_cycles=2)
model.program_weight(0, 0, 120)
spikes, voltage, refractory = model.step(1, True, True)
assert spikes[0] == 0 and voltage[0] == 0  # Input is pipelined.
spikes, voltage, refractory = model.step(0, False, True)
assert spikes[0] == 1 and voltage[0] == 20  # 120 - threshold 100.
print('Threshold crossing:', spikes[0], voltage[0], refractory[0])
for cycle in range(2):
    spikes, voltage, refractory = model.step(1, True, True)
    assert spikes[0] == 0
    print('Refractory step', cycle, 'voltage', voltage[0], 'active', refractory[0])
print('PASS: pipeline, threshold crossing, and two refractory steps')
PY
```

The inputs target row 0, and only column/neuron 0 has a nonzero weight. First the column sum enters the pipeline; the next cycle consumes it. Firing subtracts the threshold rather than setting the membrane blindly to zero. Refractory state suppresses the following firing opportunities.

## 3. Try three variations

1. Set weight to 50 and observe integration across multiple ticks before crossing threshold.
2. Set a negative weight and observe the resting-potential floor. Negative current is not unsigned overflow.
3. Program a second column, then compare the two neurons' spike and membrane traces.

Predict the result before running, then explain any mismatch using pipeline registers and timestep behavior. These variations are exercises; adjust assertions to the intended input contract.

## 4. Move from model behavior to RTL evidence

The upstream `tests/test_lif_tile_8x8.py` compares RTL with reference behavior, and the verification script documents simulator/runtime requirements. Running the Python snippet establishes only reference-model behavior. An RTL change needs a new RTL regression, not just rerunning this snippet.

Existing coverage reports are historical and partial. Keep fresh run logs separate from those records. Simulated neuron behavior and open-tool Nangate45 artifacts do not establish physical FeFET behavior, energy measured on silicon, or complete implementation signoff.

## Troubleshooting

If the import fails, run from the `lif-spiking-core` checkout and confirm the `tests` path. If firing appears one cycle late, trace `col_sum_pipe` and `timestep_tick_pipe`. If assertions fail after changing parameters, write down your expected timing before changing the test.
