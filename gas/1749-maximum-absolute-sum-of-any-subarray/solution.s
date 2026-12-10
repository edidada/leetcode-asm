# LeetCode 1749. Maximum Absolute Sum of Any Subarray
# int maxAbsoluteSum(int *nums, int numsSize)
# 任意子数组和等于两个前缀和之差，因此最大绝对值等于最大前缀和减最小前缀和。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maxAbsoluteSum
    .type   maxAbsoluteSum, @function
maxAbsoluteSum:
    xorl    %eax, %eax              # prefix = 0
    xorl    %ecx, %ecx              # max prefix
    xorl    %edx, %edx              # min prefix
    xorl    %r8d, %r8d              # i
    testl   %esi, %esi
    jle     .Lma_done

.Lma_loop:
    addl    (%rdi,%r8,4), %eax
    cmpl    %ecx, %eax
    jle     .Lma_chk_min
    movl    %eax, %ecx
.Lma_chk_min:
    cmpl    %edx, %eax
    jge     .Lma_next
    movl    %eax, %edx
.Lma_next:
    incl    %r8d
    cmpl    %esi, %r8d
    jl      .Lma_loop

.Lma_done:
    movl    %ecx, %eax
    subl    %edx, %eax
    ret
    .size   maxAbsoluteSum, .-maxAbsoluteSum

    .section .note.GNU-stack,"",@progbits