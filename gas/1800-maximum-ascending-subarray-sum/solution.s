# LeetCode 1800. Maximum Ascending Subarray Sum
# int maxAscendingSum(int *nums, int numsSize)
# 顺序扫描，累加严格递增的连续段，同时记录最大和。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maxAscendingSum
    .type   maxAscendingSum, @function
maxAscendingSum:
    movl    (%rdi), %eax            # 当前最大和
    movl    %eax, %edx              # 当前递增段的和
    movl    $1, %ecx                # 下标

.Lma_loop:
    cmpl    %esi, %ecx
    jge     .Lma_done
    movl    (%rdi,%rcx,4), %r8d
    cmpl    -4(%rdi,%rcx,4), %r8d
    jle     .Lma_restart
    addl    %r8d, %edx
    cmpl    %r8d, %edx
    jge     .Lma_compare

.Lma_restart:
    movl    %r8d, %edx

.Lma_compare:
    cmpl    %eax, %edx
    jle     .Lma_next
    movl    %edx, %eax

.Lma_next:
    incl    %ecx
    jmp     .Lma_loop

.Lma_done:
    ret
    .size   maxAscendingSum, .-maxAscendingSum

    .section .note.GNU-stack,"",@progbits