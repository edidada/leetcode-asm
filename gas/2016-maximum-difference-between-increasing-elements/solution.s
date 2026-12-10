# LeetCode 2016. Maximum Difference Between Increasing Elements
# int maximumDifference(int *nums, int numsSize)
# 维护扫描到的最小值，用当前值减去它更新最大差值；不存在则返回 -1。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maximumDifference
    .type   maximumDifference, @function
maximumDifference:
    movl    (%rdi), %r8d            # 目前最小值
    movl    $-1, %eax               # 最大差值
    movl    $1, %ecx

.Lmd_loop:
    cmpl    %esi, %ecx
    jge     .Lmd_done
    movl    (%rdi,%rcx,4), %edx
    cmpl    %r8d, %edx
    jle     .Lmd_new_min
    movl    %edx, %r9d
    subl    %r8d, %r9d
    cmpl    %eax, %r9d
    jle     .Lmd_next
    movl    %r9d, %eax
    jmp     .Lmd_next

.Lmd_new_min:
    movl    %edx, %r8d
.Lmd_next:
    incl    %ecx
    jmp     .Lmd_loop

.Lmd_done:
    ret
    .size   maximumDifference, .-maximumDifference

    .section .note.GNU-stack,"",@progbits