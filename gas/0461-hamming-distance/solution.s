# LeetCode 461. Hamming Distance
# int hammingDistance(int x, int y)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 异或后逐位统计 1 的个数。

    .text
    .globl  hammingDistance
    .type   hammingDistance, @function
hammingDistance:
    movl    %edi, %ecx
    xorl    %esi, %ecx
    xorl    %eax, %eax
.Lhd_loop:
    movl    %ecx, %edx
    andl    $1, %edx
    addl    %edx, %eax
    shrl    $1, %ecx
    jnz     .Lhd_loop
    ret
    .size   hammingDistance, .-hammingDistance

    .section .note.GNU-stack,"",@progbits
