# LeetCode 123. Best Time to Buy and Sell Stock III
# int maxProfit3(int *prices, int pricesSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = prices, esi = n
# 四状态滚动 DP：买入1 / 卖出1 / 买入2 / 卖出2

    .text
    .globl  maxProfit3
    .type   maxProfit3, @function
maxProfit3:
    testl   %esi, %esi
    jz      .Lbp3_zero
    movl    (%rdi), %r8d
    negl    %r8d                    # buy1 = -price
    xorl    %r9d, %r9d              # sell1
    movl    $-100000000, %r10d      # buy2
    xorl    %r11d, %r11d            # sell2
    xorl    %ecx, %ecx
.Lbp3_loop:
    cmpl    %esi, %ecx
    jge     .Lbp3_done
    movl    (%rdi,%rcx,4), %edx
    movl    %edx, %eax
    negl    %eax
    cmpl    %r8d, %eax
    jle     .Lbp3_b1
    movl    %eax, %r8d              # buy1 = max(buy1, -price)
.Lbp3_b1:
    movl    %r8d, %eax
    addl    %edx, %eax
    cmpl    %r9d, %eax
    jle     .Lbp3_s1
    movl    %eax, %r9d              # sell1 = max(sell1, buy1 + price)
.Lbp3_s1:
    movl    %r9d, %eax
    subl    %edx, %eax
    cmpl    %r10d, %eax
    jle     .Lbp3_b2
    movl    %eax, %r10d             # buy2 = max(buy2, sell1 - price)
.Lbp3_b2:
    movl    %r10d, %eax
    addl    %edx, %eax
    cmpl    %r11d, %eax
    jle     .Lbp3_next
    movl    %eax, %r11d             # sell2 = max(sell2, buy2 + price)
.Lbp3_next:
    incl    %ecx
    jmp     .Lbp3_loop
.Lbp3_done:
    movl    %r11d, %eax
    ret
.Lbp3_zero:
    xorl    %eax, %eax
    ret
    .size   maxProfit3, .-maxProfit3

    .section .note.GNU-stack,"",@progbits