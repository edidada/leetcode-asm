# LeetCode 693. Binary Number with Alternating Bits
# bool hasAlternatingBits(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 al
# x = n ^ (n >> 1)，若 x 的二进制位全为 1 则相邻位交替

    .text
    .globl  hasAlternatingBits
    .type   hasAlternatingBits, @function
hasAlternatingBits:
    movl    %edi, %eax
    movl    %edi, %edx
    shrl    $1, %edx
    xorl    %edx, %eax
    movl    %eax, %edx
    incl    %edx
    andl    %edx, %eax              # 全 1 时 x & (x+1) == 0
    sete    %al
    movzbl  %al, %eax
    ret
    .size   hasAlternatingBits, .-hasAlternatingBits

    .section .note.GNU-stack,"",@progbits