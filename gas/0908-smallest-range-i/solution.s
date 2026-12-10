# LeetCode 908. Smallest Range I
# int smallestRangeI(int *nums, int numsSize, int k)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, edx = k, 返回值 eax
# 答案为 max(0, (max - min) - 2 * k)

    .text
    .globl  smallestRangeI
    .type   smallestRangeI, @function
smallestRangeI:
    movl    (%rdi), %eax            # min
    movl    %eax, %ecx              # max
    movl    $1, %r8d
.Lsri_loop:
    cmpl    %esi, %r8d
    jge     .Lsri_compute
    movl    (%rdi,%r8,4), %r9d
    cmpl    %eax, %r9d
    cmovl   %r9d, %eax
    cmpl    %ecx, %r9d
    cmovg   %r9d, %ecx
    incl    %r8d
    jmp     .Lsri_loop
.Lsri_compute:
    subl    %eax, %ecx              # max - min
    addl    %edx, %edx              # 2 * k
    subl    %edx, %ecx
    movl    %ecx, %eax
    testl   %eax, %eax
    jge     .Lsri_done
    xorl    %eax, %eax
.Lsri_done:
    ret
    .size   smallestRangeI, .-smallestRangeI

    .section .note.GNU-stack,"",@progbits