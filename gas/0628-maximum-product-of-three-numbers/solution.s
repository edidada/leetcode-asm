# LeetCode 628. Maximum Product of Three Numbers
# int maximumProduct(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 答案只可能是最大的三个数之积，或最大数乘最小两个负数

    .text
    .globl  maximumProduct
    .type   maximumProduct, @function
maximumProduct:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movabsq $-1000000000000000000, %rax
    movq    %rax, %r8               # max1
    movq    %rax, %r9               # max2
    movq    %rax, %r10              # max3
    negq    %rax
    movq    %rax, %r11              # min1
    movq    %rax, %r12              # min2
    xorl    %ecx, %ecx
.Lmpt_loop:
    cmpl    %esi, %ecx
    jge     .Lmpt_compute
    movslq  (%rdi,%rcx,4), %r13
    cmpq    %r8, %r13
    jle     .Lmpt_try_max2
    movq    %r9, %r10
    movq    %r8, %r9
    movq    %r13, %r8
    jmp     .Lmpt_mins
.Lmpt_try_max2:
    cmpq    %r9, %r13
    jle     .Lmpt_try_max3
    movq    %r9, %r10
    movq    %r13, %r9
    jmp     .Lmpt_mins
.Lmpt_try_max3:
    cmpq    %r10, %r13
    jle     .Lmpt_mins
    movq    %r13, %r10
.Lmpt_mins:
    cmpq    %r11, %r13
    jge     .Lmpt_try_min2
    movq    %r11, %r12
    movq    %r13, %r11
    jmp     .Lmpt_next
.Lmpt_try_min2:
    cmpq    %r12, %r13
    jge     .Lmpt_next
    movq    %r13, %r12
.Lmpt_next:
    incl    %ecx
    jmp     .Lmpt_loop
.Lmpt_compute:
    movq    %r8, %r14
    imulq   %r9, %r14
    imulq   %r10, %r14              # max1 * max2 * max3
    movq    %r8, %r15
    imulq   %r11, %r15
    imulq   %r12, %r15              # max1 * min1 * min2
    cmpq    %r14, %r15
    cmovg   %r15, %r14
    movl    %r14d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumProduct, .-maximumProduct

    .section .note.GNU-stack,"",@progbits