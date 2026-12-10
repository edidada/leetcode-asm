# LeetCode 724. Find Pivot Index
# int pivotIndex(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 先求总和，再从左向右维护左侧和，判断左右是否相等

    .text
    .globl  pivotIndex
    .type   pivotIndex, @function
pivotIndex:
    xorl    %eax, %eax              # 总和
    xorl    %ecx, %ecx
.Lpi_sum:
    cmpl    %esi, %ecx
    jge     .Lpi_scan_start
    addl    (%rdi,%rcx,4), %eax
    incl    %ecx
    jmp     .Lpi_sum
.Lpi_scan_start:
    xorl    %ecx, %ecx
    xorl    %edx, %edx              # 左侧和
.Lpi_loop:
    cmpl    %esi, %ecx
    jge     .Lpi_not_found
    movl    %eax, %r8d
    subl    %edx, %r8d
    subl    (%rdi,%rcx,4), %r8d     # 右侧和
    cmpl    %r8d, %edx
    je      .Lpi_found
    addl    (%rdi,%rcx,4), %edx
    incl    %ecx
    jmp     .Lpi_loop
.Lpi_found:
    movl    %ecx, %eax
    ret
.Lpi_not_found:
    movl    $-1, %eax
    ret
    .size   pivotIndex, .-pivotIndex

    .section .note.GNU-stack,"",@progbits