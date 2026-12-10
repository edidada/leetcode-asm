# LeetCode 461. Hamming Distance
# int hammingDistance(int x, int y)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = x, esi = y, 返回值 eax
# 异或后统计 1 的个数（n &= n - 1）

    .text
    .globl  hammingDistance
    .type   hammingDistance, @function
hammingDistance:
    xorl    %esi, %edi
    xorl    %eax, %eax
.Lhd_loop:
    testl   %edi, %edi
    jz      .Lhd_done
    leal    -1(%rdi), %edx
    andl    %edx, %edi
    incl    %eax
    jmp     .Lhd_loop
.Lhd_done:
    ret
    .size   hammingDistance, .-hammingDistance

    .section .note.GNU-stack,"",@progbits