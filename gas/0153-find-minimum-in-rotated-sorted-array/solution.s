# LeetCode 153. Find Minimum in Rotated Sorted Array
# int findMin(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 二分：nums[mid] 与 nums[hi] 比较决定收缩方向。

    .text
    .globl  findMin
    .type   findMin, @function
findMin:
    xorl    %ecx, %ecx
    movl    %esi, %edx
    decl    %edx
.Lfm_l:
    cmpl    %edx, %ecx
    jge     .Lfm_d
    movl    %ecx, %eax
    addl    %edx, %eax
    shrl    $1, %eax
    movl    (%rdi,%rax,4), %r8d
    movl    (%rdi,%rdx,4), %r9d
    cmpl    %r9d, %r8d
    jle     .Lfm_left
    movl    %eax, %ecx
    incl    %ecx
    jmp     .Lfm_l
.Lfm_left:
    movl    %eax, %edx
    jmp     .Lfm_l
.Lfm_d:
    movl    (%rdi,%rcx,4), %eax
    ret
    .size   findMin, .-findMin

    .section .note.GNU-stack,"",@progbits