# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3550. Smallest Index With Digit Sum Equal to Index
    # int smallestIndex(int *nums, int numsSize)
    # 从左到右检查每个元素，返回第一个数位和等于下标的位置，否则返回 -1。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl smallestIndex
smallestIndex:
    xorl %ecx, %ecx  # i = 0
.LsmallestIndexouter:
    cmpl %esi, %ecx
    jge .LsmallestIndexnot_found
    movl (%rdi,%rcx,4), %eax
    xorl %r8d, %r8d  # digit sum
.LsmallestIndexdigit_loop:
    testl %eax, %eax
    jz .LsmallestIndexcheck
    xorl %edx, %edx
    movl $10, %r9d
    divl %r9d  # edx = digit
    addl %edx, %r8d
    jmp .LsmallestIndexdigit_loop
.LsmallestIndexcheck:
    cmpl %ecx, %r8d
    je .LsmallestIndexfound
    incl %ecx
    jmp .LsmallestIndexouter
.LsmallestIndexfound:
    movl %ecx, %eax
    ret
.LsmallestIndexnot_found:
    movl $-1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

