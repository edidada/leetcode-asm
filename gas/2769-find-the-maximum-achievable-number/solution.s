# LeetCode 2769. Find the Maximum Achievable Number
# int theMaximumAchievableX(int num, int t)
# 每次可以对 x 加 1、对 num 减 1，共 t 次，因此最大值为 num + 2t。
#
# System V AMD64 ABI: edi = num, esi = t, 返回值 eax

    .text
    .globl  theMaximumAchievableX
    .type   theMaximumAchievableX, @function
theMaximumAchievableX:
    movl    %edi, %eax
    leal    (%rax,%rsi,2), %eax
    ret
    .size   theMaximumAchievableX, .-theMaximumAchievableX

    .section .note.GNU-stack,"",@progbits