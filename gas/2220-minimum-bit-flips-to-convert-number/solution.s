# LeetCode 2220. Minimum Bit Flips to Convert Number
# int minBitFlips(int start, int goal)
# 异或后二进制中 1 的个数就是需要翻转的位数。
#
# System V AMD64 ABI: edi = start, esi = goal, 返回值 eax

    .text
    .globl  minBitFlips
    .type   minBitFlips, @function
minBitFlips:
    movl    %edi, %eax
    xorl    %esi, %eax              # 不同的位
    xorl    %ecx, %ecx              # popcount

.Lmb_loop:
    testl   %eax, %eax
    jz      .Lmb_done
    movl    %eax, %edx
    andl    $1, %edx
    addl    %edx, %ecx
    shrl    $1, %eax
    jmp     .Lmb_loop

.Lmb_done:
    movl    %ecx, %eax
    ret
    .size   minBitFlips, .-minBitFlips

    .section .note.GNU-stack,"",@progbits