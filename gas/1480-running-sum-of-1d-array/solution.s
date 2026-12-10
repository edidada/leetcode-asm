# LeetCode 1480. Running Sum of 1d Array
# int *runningSum(int *nums, int numsSize, int *returnSize)
# 原地计算前缀和并返回原数组。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  runningSum
    .type   runningSum, @function
runningSum:
    movl    %esi, (%rdx)
    movq    %rdi, %rax
    testl   %esi, %esi
    jle     .Lrs_done
    movl    (%rdi), %r9d            # prefix
    movl    $1, %ecx

.Lrs_loop:
    cmpl    %esi, %ecx
    jge     .Lrs_done
    addl    (%rdi,%rcx,4), %r9d
    movl    %r9d, (%rdi,%rcx,4)
    incl    %ecx
    jmp     .Lrs_loop

.Lrs_done:
    ret
    .size   runningSum, .-runningSum

    .section .note.GNU-stack,"",@progbits