# LeetCode 3196. Maximize Total Cost of Alternating Subarrays
# long long maximumTotalCost(int *nums, int numsSize)
# dp_plus  = 以 + 号结束当前子数组时的最大总代价
# dp_minus = 以 - 号结束当前子数组时的最大总代价
# 每个元素可以开启新子数组（+），也可以延续上一个子数组（符号取反）。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  maximumTotalCost
    .type   maximumTotalCost, @function
maximumTotalCost:
    testl   %esi, %esi
    jle     .Lmtc_zero
    movslq  (%rdi), %r8             # dp_plus
    movabsq $0x8000000000000000, %r9 # dp_minus = -inf
    movl    $1, %ecx
.Lmtc_loop:
    cmpl    %esi, %ecx
    jge     .Lmtc_done
    movslq  (%rdi,%rcx,4), %r10
    movq    %r8, %rax
    cmpq    %r9, %rax
    cmovlq  %r9, %rax
    addq    %r10, %rax              # 新 dp_plus
    movq    %r8, %r11
    subq    %r10, %r11              # 新 dp_minus
    movq    %rax, %r8
    movq    %r11, %r9
    incl    %ecx
    jmp     .Lmtc_loop
.Lmtc_done:
    movq    %r8, %rax
    cmpq    %r9, %rax
    cmovlq  %r9, %rax
    ret
.Lmtc_zero:
    xorl    %eax, %eax
    ret
    .size   maximumTotalCost, .-maximumTotalCost

    .section .note.GNU-stack,"",@progbits