# LeetCode 521. Longest Uncommon Subsequence I
# int findLUSlength(char *a, char *b)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 两串不同则答案是较长串的长度，相同则返回 -1。

    .text
    .globl  findLUSlength
    .type   findLUSlength, @function
findLUSlength:
    xorl    %ecx, %ecx
.Llu_cmp:
    movzbl  (%rdi,%rcx), %eax
    movzbl  (%rsi,%rcx), %edx
    cmpl    %edx, %eax
    jne     .Llu_diff
    testl   %eax, %eax
    jz      .Llu_same
    incl    %ecx
    jmp     .Llu_cmp
.Llu_diff:
    xorl    %ecx, %ecx
.Llu_l1:
    cmpb    $0, (%rdi,%rcx)
    je      .Llu_l1d
    incl    %ecx
    jmp     .Llu_l1
.Llu_l1d:
    movl    %ecx, %eax
    xorl    %ecx, %ecx
.Llu_l2:
    cmpb    $0, (%rsi,%rcx)
    je      .Llu_l2d
    incl    %ecx
    jmp     .Llu_l2
.Llu_l2d:
    cmpl    %ecx, %eax
    jge     .Llu_ret
    movl    %ecx, %eax
.Llu_ret:
    ret
.Llu_same:
    movl    $-1, %eax
    ret
    .size   findLUSlength, .-findLUSlength

    .section .note.GNU-stack,"",@progbits
