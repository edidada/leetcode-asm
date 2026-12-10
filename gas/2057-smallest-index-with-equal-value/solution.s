# LeetCode 2057. Smallest Index With Equal Value
# int smallestEqual(int *nums, int numsSize)
# 从左往右找第一个满足 i 模 10 等于 nums[i] 的下标，找不到返回 -1。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  smallestEqual
    .type   smallestEqual, @function
smallestEqual:
    xorl    %ecx, %ecx

.Lse_loop:
    cmpl    %esi, %ecx
    jge     .Lse_none
    movl    %ecx, %eax
    xorl    %edx, %edx
    movl    $10, %r8d
    divl    %r8d                    # edx = i % 10
    cmpl    (%rdi,%rcx,4), %edx
    je      .Lse_found
    incl    %ecx
    jmp     .Lse_loop

.Lse_found:
    movl    %ecx, %eax
    ret
.Lse_none:
    movl    $-1, %eax
    ret
    .size   smallestEqual, .-smallestEqual

    .section .note.GNU-stack,"",@progbits