# LeetCode 35. Search Insert Position
# int searchInsert(int *nums, int numsSize, int target)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, edx = target
# 二分查找；未命中时 lo 即插入位置

    .text
    .globl  searchInsert
    .type   searchInsert, @function
searchInsert:
    xorl    %eax, %eax              # lo = 0
    movl    %esi, %ecx              # hi = n（开区间）
.Lsi_loop:
    cmpl    %ecx, %eax
    jge     .Lsi_done
    leal    (%rax,%rcx), %r8d
    sarl    $1, %r8d                # mid
    movl    (%rdi,%r8,4), %r9d
    cmpl    %edx, %r9d
    je      .Lsi_found
    jl      .Lsi_right
    movl    %r8d, %ecx              # hi = mid
    jmp     .Lsi_loop
.Lsi_right:
    leal    1(%r8), %eax            # lo = mid + 1
    jmp     .Lsi_loop
.Lsi_found:
    movl    %r8d, %eax
.Lsi_done:
    ret
    .size   searchInsert, .-searchInsert

    .section .note.GNU-stack,"",@progbits