# LeetCode 3190. Find Minimum Operations to Make All Elements Divisible by Three
# int minimumOperationsDiv3(int *nums, int numsSize)
# 每次可以把一个元素加一或减一，所以只需统计不能被 3 整除的元素个数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minimumOperationsDiv3
    .type   minimumOperationsDiv3, @function
minimumOperationsDiv3:
    xorl    %r9d, %r9d              # operations
    xorl    %ecx, %ecx              # i = 0
    movl    $3, %r8d

.Lmd3_loop:
    cmpl    %esi, %ecx
    jge     .Lmd3_done
    movl    (%rdi,%rcx,4), %eax
    xorl    %edx, %edx
    divl    %r8d
    testl   %edx, %edx              # nums[i] % 3 == 0 ?
    je      .Lmd3_skip
    incl    %r9d
.Lmd3_skip:
    incl    %ecx
    jmp     .Lmd3_loop

.Lmd3_done:
    movl    %r9d, %eax
    ret
    .size   minimumOperationsDiv3, .-minimumOperationsDiv3

    .section .note.GNU-stack,"",@progbits