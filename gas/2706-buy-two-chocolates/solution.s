# LeetCode 2706. Buy Two Chocolates
# int buyChoco(int *prices, int pricesSize, int money)
# 找出价格最低的两个巧克力。若买得起，返回剩余的钱；否则返回原来的钱。
#
# System V AMD64 ABI: rdi = prices, esi = pricesSize, edx = money

    .text
    .globl  buyChoco
    .type   buyChoco, @function
buyChoco:
    movl    $0x7fffffff, %r8d       # 最小
    movl    $0x7fffffff, %r9d       # 次小
    xorl    %ecx, %ecx

.Lbc_loop:
    cmpl    %esi, %ecx
    jge     .Lbc_check
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r8d, %eax
    jge     .Lbc_try_second
    movl    %r8d, %r9d
    movl    %eax, %r8d
    jmp     .Lbc_next
.Lbc_try_second:
    cmpl    %r9d, %eax
    jge     .Lbc_next
    movl    %eax, %r9d
.Lbc_next:
    incl    %ecx
    jmp     .Lbc_loop

.Lbc_check:
    leal    (%r8,%r9), %eax         # 两个最便宜的价格之和
    cmpl    %edx, %eax
    jg      .Lbc_not_enough
    movl    %edx, %ecx
    subl    %eax, %ecx
    movl    %ecx, %eax
    ret
.Lbc_not_enough:
    movl    %edx, %eax
    ret
    .size   buyChoco, .-buyChoco

    .section .note.GNU-stack,"",@progbits