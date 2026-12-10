# LeetCode 121. Best Time to Buy and Sell Stock
# int maxProfit(int *prices, int pricesSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = prices, esi = pricesSize, 返回值 eax
# 维护历史最低价与当前最大利润

    .text
    .globl  maxProfit
    .type   maxProfit, @function
maxProfit:
    testl   %esi, %esi
    jle     .Lbt_zero
    movl    (%rdi), %r8d            # 历史最低价
    xorl    %eax, %eax              # 最大利润
    movl    $1, %ecx
.Lbt_loop:
    cmpl    %esi, %ecx
    jge     .Lbt_done
    movl    (%rdi,%rcx,4), %edx
    movl    %edx, %r9d
    subl    %r8d, %r9d              # 当前利润
    cmpl    %eax, %r9d
    cmovg   %r9d, %eax
    cmpl    %r8d, %edx
    cmovl   %edx, %r8d              # 更新最低价
    incl    %ecx
    jmp     .Lbt_loop
.Lbt_done:
    ret
.Lbt_zero:
    xorl    %eax, %eax
    ret
    .size   maxProfit, .-maxProfit

    .section .note.GNU-stack,"",@progbits