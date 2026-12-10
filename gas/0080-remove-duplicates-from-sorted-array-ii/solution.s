# LeetCode 80. Remove Duplicates from Sorted Array II
# int removeDuplicates2(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize
# 快慢指针，同一数值最多保留两个

    .text
    .globl  removeDuplicates2
    .type   removeDuplicates2, @function
removeDuplicates2:
    cmpl    $1, %esi
    jle     .Lrd2_short
    movl    $1, %r8d                # 写指针
    movl    $1, %r9d                # 当前重复计数
    movl    $1, %ecx                # 读指针
.Lrd2_loop:
    cmpl    %esi, %ecx
    jge     .Lrd2_done
    movl    (%rdi,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
    cmpl    (%rdi,%rdx,4), %eax
    jne     .Lrd2_fresh
    cmpl    $2, %r9d
    jge     .Lrd2_skip
    incl    %r9d
    movl    %eax, (%rdi,%r8,4)
    incl    %r8d
    jmp     .Lrd2_skip
.Lrd2_fresh:
    movl    $1, %r9d
    movl    %eax, (%rdi,%r8,4)
    incl    %r8d
.Lrd2_skip:
    incl    %ecx
    jmp     .Lrd2_loop
.Lrd2_done:
    movl    %r8d, %eax
    ret
.Lrd2_short:
    movl    %esi, %eax
    ret
    .size   removeDuplicates2, .-removeDuplicates2

    .section .note.GNU-stack,"",@progbits