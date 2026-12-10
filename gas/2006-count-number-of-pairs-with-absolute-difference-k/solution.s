# LeetCode 2006. Count Number of Pairs With Absolute Difference K
# int countKDifference(int *nums, int numsSize, int k)
# 枚举 i 小于 j，统计两元素差的绝对值等于 k 的数对。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  countKDifference
    .type   countKDifference, @function
countKDifference:
    movl    %edx, %r10d             # k
    xorl    %eax, %eax              # count = 0
    xorl    %ecx, %ecx              # i = 0

.Lck_outer:
    cmpl    %esi, %ecx
    jge     .Lck_done
    movl    %ecx, %edx
    incl    %edx                    # j = i + 1

.Lck_inner:
    cmpl    %esi, %edx
    jge     .Lck_next_i
    movl    (%rdi,%rcx,4), %r8d
    subl    (%rdi,%rdx,4), %r8d
    testl   %r8d, %r8d
    jns     .Lck_abs_done
    negl    %r8d

.Lck_abs_done:
    cmpl    %r10d, %r8d
    jne     .Lck_skip
    incl    %eax

.Lck_skip:
    incl    %edx
    jmp     .Lck_inner

.Lck_next_i:
    incl    %ecx
    jmp     .Lck_outer

.Lck_done:
    ret
    .size   countKDifference, .-countKDifference

    .section .note.GNU-stack,"",@progbits