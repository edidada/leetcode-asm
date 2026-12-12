# LeetCode 154. Find Minimum in Rotated Sorted Array II
# int findMinII(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 二分 + 重复元素：nums[mid] 与 nums[hi] 相等时只能 hi--。

    .text
    .globl  findMinII
    .type   findMinII, @function
findMinII:
    xorl    %ecx, %ecx
    movl    %esi, %edx
    decl    %edx
.Lfm2_l:
    cmpl    %edx, %ecx
    jge     .Lfm2_d
    movl    %ecx, %eax
    addl    %edx, %eax
    shrl    $1, %eax
    movl    (%rdi,%rax,4), %r8d
    movl    (%rdi,%rdx,4), %r9d
    cmpl    %r9d, %r8d
    jl      .Lfm2_left
    jg      .Lfm2_right
    decl    %edx
    jmp     .Lfm2_l
.Lfm2_left:
    movl    %eax, %edx
    jmp     .Lfm2_l
.Lfm2_right:
    movl    %eax, %ecx
    incl    %ecx
    jmp     .Lfm2_l
.Lfm2_d:
    movl    (%rdi,%rcx,4), %eax
    ret
    .size   findMinII, .-findMinII

    .section .note.GNU-stack,"",@progbits