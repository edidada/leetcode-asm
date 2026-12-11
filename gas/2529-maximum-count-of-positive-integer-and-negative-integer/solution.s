# LeetCode 2529. Maximum Count of Positive Integer and Negative Integer
# int maximumCount(int *nums, int numsSize)
# 统计正数和负数个数，返回较大者。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maximumCount
    .type   maximumCount, @function
maximumCount:
    xorl    %eax, %eax              # 正数个数
    xorl    %edx, %edx              # 负数个数
    xorl    %ecx, %ecx

.Lmc_loop:
    cmpl    %esi, %ecx
    jge     .Lmc_done
    movl    (%rdi,%rcx,4), %r8d
    testl   %r8d, %r8d
    jg      .Lmc_positive
    jl      .Lmc_negative
    jmp     .Lmc_next
.Lmc_positive:
    incl    %eax
    jmp     .Lmc_next
.Lmc_negative:
    incl    %edx
.Lmc_next:
    incl    %ecx
    jmp     .Lmc_loop

.Lmc_done:
    cmpl    %edx, %eax
    cmovll  %edx, %eax
    ret
    .size   maximumCount, .-maximumCount

    .section .note.GNU-stack,"",@progbits