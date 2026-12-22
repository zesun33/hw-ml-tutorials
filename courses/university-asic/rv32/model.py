"""Small RV32I teaching interpreter. A row describes one committed instruction."""
import argparse
from pathlib import Path
from typing import NamedTuple


MASK = 0xffffffff


class Commit(NamedTuple):
    pc: int
    next_pc: int
    rd: int          # zero when no architectural register changes
    wb_data: int
    mem_read: int
    mem_write: int
    address: int
    store_data: int


def signed(bits, width):
    return bits - (1 << width) if bits >> (width - 1) else bits


def interpret(words, limit=256):
    pc = 0
    regs = [0] * 32
    data = [0] * 16
    trace = []
    while pc != len(words) * 4:
        if len(trace) >= limit:
            raise ValueError("execution limit")
        if pc % 4 or pc // 4 >= len(words):
            raise ValueError("invalid fetch")
        word = words[pc // 4]
        opcode, f3 = word & 127, (word >> 12) & 7
        rs1, rs2 = regs[(word >> 15) & 31], regs[(word >> 20) & 31]
        dest = (word >> 7) & 31
        imm = signed(word >> 20, 12)
        next_pc = pc + 4
        rd = value = read = write = address = store = 0

        if (opcode, f3) == (0x13, 0):  # ADDI
            rd, value = dest, rs1 + imm
        elif (opcode, f3) == (0x33, 0) and (word >> 25) in (0, 32):  # ADD, SUB
            rd, value = dest, (rs1 - rs2 if word >> 25 else rs1 + rs2)
        elif opcode == 0x63 and f3 in (0, 1):  # BEQ, BNE
            offset = ((word >> 31) << 12 | ((word >> 7) & 1) << 11 |
                      ((word >> 25) & 63) << 5 | ((word >> 8) & 15) << 1)
            if (rs1 == rs2) == (f3 == 0):
                next_pc = pc + signed(offset, 13)
        elif opcode in (0x03, 0x23) and f3 == 2:  # LW, SW
            if opcode == 0x23:
                imm = signed((word >> 25) << 5 | dest, 12)
            address = (rs1 + imm) & MASK
            if address % 4 or address >= len(data) * 4:
                raise ValueError("invalid word address")
            if opcode == 0x23:
                write, store = 1, rs2
                data[address // 4] = store
            else:
                read, rd, value = 1, dest, data[address // 4]
        else:
            raise ValueError(f"unsupported encoding {word:08x}")

        if rd:
            regs[rd] = value & MASK
        trace.append(Commit(pc, next_pc & MASK, rd, regs[rd], read, write, address, store))
        pc = next_pc & MASK
    return trace, regs, data


def check():
    if not __debug__:
        raise SystemExit("run with Python assertions enabled")
    program = [int(row, 16) for row in Path(__file__).with_name("sum.hex").read_text().splitlines()]
    trace, regs, data = interpret(program)
    expected_pcs = [0, 4, 8] + [12, 16, 20] * 4 + [24, 28, 32, 36, 44, 48, 52]
    assert [event.pc for event in trace] == expected_pcs
    assert [event.wb_data for event in trace if event.pc == 12] == [4, 7, 9, 10]
    assert [(event.address, event.store_data) for event in trace
            if event.mem_write] == [(0, 10), (4, 0)]
    assert [event.wb_data for event in trace if event.mem_read] == [10]
    assert data == [10] + [0] * 15
    assert regs == [0, 0, 10, 10, 0, MASK, 0] + [0] * 25
    for word, reason in [(0xffffffff, "unsupported encoding"),
                         (0x00202083, "invalid word address"),  # lw x1,2(x0)
                         (0x04002023, "invalid word address"),  # sw x0,64(x0)
                         (0x00000163, "invalid fetch"),         # beq x0,x0,+2
                         (0x00000063, "execution limit")]:     # beq x0,x0,0
        try:
            interpret([word])
        except ValueError as exc:
            assert reason in str(exc)
        else:
            raise AssertionError(f"failed to reject {word:08x}")
    print(f"PASS RV32I subset model, {len(trace)} commits from {len(program)} words, "
          "branch directions, load/store, x0, wrap, five negative programs")
    return trace


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--vectors", type=Path)
    parser.add_argument("--trace", action="store_true")
    args = parser.parse_args()
    events = check()
    if args.trace:
        for event in events:
            print(event)
    if args.vectors:
        args.vectors.write_text("".join(" ".join(f"{x:x}" for x in event) + "\n"
                                        for event in events))
