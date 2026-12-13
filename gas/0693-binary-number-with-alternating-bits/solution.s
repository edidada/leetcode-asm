# LeetCode 693. Binary Number with Alternating Bits
# bool hasAlternatingBits(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# n 与 n>>1 异或后应全为 1，等价于 x & (x+1) == 0。

    .text
    .globl  hasAlternatingBits
    .type   hasAlternatingBits, @function
hasAlternatingBits:
    movl    %edi, %eax
    movl    %edi, %ecx
    shrl    $1, %ecx
    xorl    %ecx, %eax
    movl    %eax, %edx
    incl    %edx
    andl    %edx, %eax
    testl   %eax, %eax
    jz      .Lab_yes
    xorl    %eax, %eax
    ret
.Lab_yes:
    movl    $1, %eax
    ret
    .size   hasAlternatingBits, .-hasAlternatingBits

    .section .note.GNU-stack,"",@progbits
