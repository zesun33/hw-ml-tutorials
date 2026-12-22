"""Specification, work estimate and test vectors for the 12-bit GCD lab."""
import argparse
from itertools import product
from math import gcd
from pathlib import Path
from random import Random


def reference(a, b):
    if not all(type(x) is int and 1 <= x <= 4095 for x in (a, b)):
        raise ValueError("expected two positive 12-bit unsigned integers")
    return gcd(a, b)


def trace(a, b):
    """Return starting state and the state after each subtraction."""
    reference(a, b)
    states = [(a, b)]
    while a != b:
        if a > b:
            a -= b
        else:
            b -= a
        states.append((a, b))
    return states


def cases():
    # The first request is also replayed for the two reset tests.
    yield from [(4095, 1), (1, 4095), (48, 18), (18, 48), (13, 7),
                (7, 7), (2048, 2048), (4095, 4095), (4095, 4094)]
    yield from product(range(1, 16), repeat=2)
    rng = Random(151)
    for _ in range(128):
        yield rng.randint(1, 4095), rng.randint(1, 4095)


def check():
    if not __debug__:
        raise SystemExit("run with Python assertions enabled")
    for bad in [(0, 1), (1, 0), (-1, 1), (1, 4096), (True, 2), (1, 2.0)]:
        try:
            reference(*bad)
        except ValueError:
            continue
        raise AssertionError(f"invalid input accepted {bad}")
    assert trace(48, 18) == [(48, 18), (30, 18), (12, 18), (12, 6), (6, 6)]
    assert len(trace(4095, 1)) - 1 == 4094
    # A core that drops bit 11 cannot pass this case.
    assert reference(2048, 2048) != (2048 & 0x7ff)
    vectors = []
    for a, b in cases():
        states = trace(a, b)
        answer = reference(a, b)
        assert states[-1] == (answer, answer)
        steps = len(states) - 1
        assert steps <= max(a, b) - 1
        for before, after in zip(states, states[1:]):
            assert max(after) < max(before) and min(after) > 0
        vectors.append(f"{a:03x}{b:03x} {answer:x} {steps} {steps + 2}")
    print(f"PASS GCD model, {len(vectors)} cases including all 225 positive "
          "4-bit pairs, maximum 4094 subtractions")
    return vectors


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--vectors", type=Path)
    parser.add_argument("--trace", nargs=2, type=int, metavar=("A", "B"))
    args = parser.parse_args()
    if args.trace:
        for index, state in enumerate(trace(*args.trace)):
            print(index, *state)
    else:
        rows = check()
        if args.vectors:
            args.vectors.write_text("\n".join(rows) + "\n")
