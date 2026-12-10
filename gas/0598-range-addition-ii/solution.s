# LeetCode 598. Range Addition II
# int maxCount(int m, int n, int **ops, int opsSize, int *opsColSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = m, esi = n, rdx = ops, ecx = opsSize
# 所有操作的交集是 [0, minA) x [0, minB)，答案为 minA * minB

    .text
    .globl  maxCount
    .type   maxCount, @function
maxCount:
    movl    %edi, %eax              # min a
    movl    %esi, %r9d              # min b
    xorl    %r10d, %r10d
.Lmac_loop:
    cmpl    %ecx, %r10d
    jge     .Lmac_done
    movq    (%rdx,%r10,8), %r11
    movl    (%r11), %edi
    movl    4(%r11), %esi
    cmpl    %eax, %edi
    cmovl   %edi, %eax
    cmpl    %r9d, %esi
    cmovl   %esi, %r9d
    incl    %r10d
    jmp     .Lmac_loop
.Lmac_done:
    imull   %r9d, %eax
    ret
    .size   maxCount, .-maxCount

    .section .note.GNU-stack,"",@progbits