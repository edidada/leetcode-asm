# LeetCode 309. Best Time to Buy and Sell Stock with Cooldown
# int maxProfit(int *prices, int pricesSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = prices, esi = pricesSize
# 三状态滚动 DP：hold / sold / rest

    .text
    .globl  maxProfit
    .type   maxProfit, @function
maxProfit:
    movl    $0xC0000000, %eax       # hold = 很小的负数
    xorl    %ecx, %ecx              # sold
    xorl    %edx, %edx              # rest
    xorl    %r8d, %r8d
.Lcd_loop:
    cmpl    %esi, %r8d
    jge     .Lcd_done
    movl    (%rdi,%r8,4), %r9d
    movl    %eax, %r10d
    addl    %r9d, %r10d             # newSold = hold + price
    movl    %edx, %r11d
    subl    %r9d, %r11d             # rest - price
    cmpl    %eax, %r11d
    jle     .Lcd_hold_ok
    movl    %r11d, %eax             # hold = max(hold, rest - price)
.Lcd_hold_ok:
    cmpl    %edx, %ecx
    jle     .Lcd_rest_ok
    movl    %ecx, %edx              # rest = max(rest, sold)
.Lcd_rest_ok:
    movl    %r10d, %ecx             # sold = newSold
    incl    %r8d
    jmp     .Lcd_loop
.Lcd_done:
    movl    %ecx, %eax
    cmpl    %edx, %eax
    jge     .Lcd_ret
    movl    %edx, %eax
.Lcd_ret:
    ret
    .size   maxProfit, .-maxProfit

    .section .note.GNU-stack,"",@progbits