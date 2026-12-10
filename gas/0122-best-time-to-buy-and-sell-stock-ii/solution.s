# LeetCode 122. Best Time to Buy and Sell Stock II
# int maxProfit(int *prices, int pricesSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = prices, esi = pricesSize, 返回值 eax
# 贪心累加所有相邻上涨的差值

    .text
    .globl  maxProfit
    .type   maxProfit, @function
maxProfit:
    xorl    %eax, %eax
    movl    $1, %ecx
.Lbp2_loop:
    cmpl    %esi, %ecx
    jge     .Lbp2_done
    movl    (%rdi,%rcx,4), %edx
    movl    -4(%rdi,%rcx,4), %r8d
    cmpl    %r8d, %edx
    jle     .Lbp2_next
    subl    %r8d, %edx
    addl    %edx, %eax
.Lbp2_next:
    incl    %ecx
    jmp     .Lbp2_loop
.Lbp2_done:
    ret
    .size   maxProfit, .-maxProfit

    .section .note.GNU-stack,"",@progbits