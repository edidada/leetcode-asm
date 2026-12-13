# LeetCode 696. Count Binary Substrings
# int countBinarySubstrings(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 按连续相同字符分组，累加相邻两组长度的较小值。

    .text
    .globl  countBinarySubstrings
    .type   countBinarySubstrings, @function
countBinarySubstrings:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
    movl    $1, %edx
    movl    $1, %r8d
.Lcb_loop:
    movzbl  (%rdi,%r8), %r9d
    testl   %r9d, %r9d
    jz      .Lcb_done
    movzbl  -1(%rdi,%r8), %r10d
    cmpl    %r10d, %r9d
    jne     .Lcb_change
    incl    %edx
    jmp     .Lcb_after
.Lcb_change:
    movl    %edx, %ecx
    movl    $1, %edx
.Lcb_after:
    movl    %ecx, %r10d
    cmpl    %edx, %r10d
    jle     .Lcb_min
    movl    %edx, %r10d
.Lcb_min:
    addl    %r10d, %eax
    incl    %r8d
    jmp     .Lcb_loop
.Lcb_done:
    ret
    .size   countBinarySubstrings, .-countBinarySubstrings

    .section .note.GNU-stack,"",@progbits
