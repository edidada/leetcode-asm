# LeetCode 1005. Maximize Sum Of Array After K Negations
# int largestSumAfterKNegations(int *nums, int numsSize, int k)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, edx = k
# 值域仅 -100..100，用计数数组从最小负数开始翻转，剩余 k 只看奇偶

    .text
    .globl  largestSumAfterKNegations
    .type   largestSumAfterKNegations, @function
largestSumAfterKNegations:
    leaq    kn_cnt(%rip), %r8
    movl    %edx, %r11d             # 剩余翻转次数
    xorl    %ecx, %ecx
.Lkn_clr:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $201, %ecx
    jl      .Lkn_clr
    xorl    %ecx, %ecx
    xorl    %r9d, %r9d              # 当前总和
.Lkn_cnt:
    cmpl    %esi, %ecx
    jge     .Lkn_neg_setup
    movl    (%rdi,%rcx,4), %eax
    addl    %eax, %r9d
    movl    %eax, %edx
    addl    $100, %edx              # 平移到非负下标
    incl    (%r8,%rdx,4)
    incl    %ecx
    jmp     .Lkn_cnt
.Lkn_neg_setup:
    movl    $-100, %ecx
.Lkn_neg:
    cmpl    $0, %ecx
    jge     .Lkn_parity
    movl    %ecx, %edx
    addl    $100, %edx
    movl    (%r8,%rdx,4), %eax
    testl   %eax, %eax
    jz      .Lkn_next_v
    movl    %eax, %r10d
    cmpl    %r11d, %r10d
    jle     .Lkn_have_m
    movl    %r11d, %r10d            # 最多翻转 k 次
.Lkn_have_m:
    subl    %r10d, %r11d
    subl    %r10d, (%r8,%rdx,4)
    movl    %ecx, %eax
    negl    %eax
    addl    %eax, %eax
    imull   %r10d, %eax             # 每个翻转使总和增加 -2v
    addl    %eax, %r9d
    movl    %ecx, %edx
    negl    %edx
    addl    $100, %edx
    addl    %r10d, (%r8,%rdx,4)     # 计数搬到相反数
.Lkn_next_v:
    incl    %ecx
    jmp     .Lkn_neg
.Lkn_parity:
    testl   $1, %r11d
    jz      .Lkn_done
    movl    $0, %ecx
.Lkn_find_min:
    cmpl    $101, %ecx
    jge     .Lkn_done
    movl    %ecx, %edx
    addl    $100, %edx
    cmpl    $0, (%r8,%rdx,4)
    jne     .Lkn_got_min
    incl    %ecx
    jmp     .Lkn_find_min
.Lkn_got_min:
    addl    %ecx, %ecx              # 2 * 最小值
    subl    %ecx, %r9d
.Lkn_done:
    movl    %r9d, %eax
    ret
    .size   largestSumAfterKNegations, .-largestSumAfterKNegations

    .bss
    .align  4
kn_cnt:
    .zero   804

    .section .note.GNU-stack,"",@progbits