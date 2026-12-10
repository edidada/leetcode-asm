# LeetCode 521. Longest Uncommon Subsequence I
# int findLUSlength(char *a, char *b)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = a, rsi = b, 返回值 eax
# 两串不同则较长者本身即最长特殊子序列，相同则无解返回 -1

    .text
    .globl  findLUSlength
    .type   findLUSlength, @function
findLUSlength:
    movq    %rdi, %rax
    movq    %rsi, %rdx
.Llu_compare:
    movb    (%rax), %cl
    cmpb    (%rdx), %cl
    jne     .Llu_different
    testb   %cl, %cl
    jz      .Llu_same
    incq    %rax
    incq    %rdx
    jmp     .Llu_compare
.Llu_same:
    movl    $-1, %eax
    ret
.Llu_different:
    xorl    %eax, %eax
.Llu_len1:
    cmpb    $0, (%rdi,%rax)
    je      .Llu_len2
    incl    %eax
    jmp     .Llu_len1
.Llu_len2:
    xorl    %edx, %edx
.Llu_len2_loop:
    cmpb    $0, (%rsi,%rdx)
    je      .Llu_compare_len
    incl    %edx
    jmp     .Llu_len2_loop
.Llu_compare_len:
    cmpl    %edx, %eax
    cmovl   %edx, %eax
    ret
    .size   findLUSlength, .-findLUSlength

    .section .note.GNU-stack,"",@progbits