# Assemble as RV32I with no compressed instructions, starting at address zero.
# The bench stops on reaching the end label. No operating system is involved.
    .text
    .globl _start
_start:
    addi x0, x0, 31
    addi x1, x0, 4
    addi x2, x0, 0
loop:
    add  x2, x2, x1
    addi x1, x1, -1
    bne  x1, x0, loop
    sw   x2, 0(x0)
    lw   x3, 0(x0)
    sub  x4, x3, x2
    beq  x4, x0, wrap
    sw   x0, 0(x0)
wrap:
    addi x5, x0, -1
    addi x6, x5, 1
    sw   x6, 4(x0)
end:
