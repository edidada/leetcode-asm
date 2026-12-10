# LeetCode 334. Increasing Triplet Subsequence
# int increasingTriplet(int *nums, int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n
# 维护两个最小值：出现比两者都大的元素即存在三元组

    .text
    .globl  increasingTriplet
    .type   increasingTriplet, @function
increasingTriplet:
    movl    $2147483647, %r8d       # first
    movl    $2147483647, %r9d       # second
    xorl    %ecx, %ecx
.Lit2_loop:
    cmpl    %esi, %ecx
    jge     .Lit2_no
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r8d, %eax
    jle     .Lit2_set_first
    cmpl    %r9d, %eax
    jle     .Lit2_set_second
    movl    $1, %eax
    ret
.Lit2_set_first:
    movl    %eax, %r8d
    jmp     .Lit2_next
.Lit2_set_second:
    movl    %eax, %r9d
.Lit2_next:
    incl    %ecx
    jmp     .Lit2_loop
.Lit2_no:
    xorl    %eax, %eax
    ret
    .size   increasingTriplet, .-increasingTriplet

    .section .note.GNU-stack,"",@progbits