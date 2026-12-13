# LeetCode 459. Repeated Substring Pattern
# bool repeatedSubstringPattern(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 枚举能整除长度的子串长度 d，检查 s[i] == s[i-d]。

    .text
    .globl  repeatedSubstringPattern
    .type   repeatedSubstringPattern, @function
repeatedSubstringPattern:
    xorl    %ecx, %ecx
.Lrp_len:
    cmpb    $0, (%rdi,%rcx)
    je      .Lrp_lend
    incl    %ecx
    jmp     .Lrp_len
.Lrp_lend:
    movl    %ecx, %r8d
    cmpl    $2, %r8d
    jl      .Lrp_no
    movl    $1, %r9d
.Lrp_dloop:
    leal    (%r9,%r9), %eax
    cmpl    %r8d, %eax
    jg      .Lrp_no
    movl    %r8d, %eax
    xorl    %edx, %edx
    divl    %r9d
    testl   %edx, %edx
    jnz     .Lrp_dnext
    xorl    %ecx, %ecx
.Lrp_cl:
    cmpl    %r8d, %ecx
    jge     .Lrp_yes
    movl    %ecx, %r10d
    subl    %r9d, %r10d
    js      .Lrp_cn
    movzbl  (%rdi,%rcx), %eax
    movzbl  (%rdi,%r10), %edx
    cmpl    %edx, %eax
    jne     .Lrp_dnext
.Lrp_cn:
    incl    %ecx
    jmp     .Lrp_cl
.Lrp_dnext:
    incl    %r9d
    jmp     .Lrp_dloop
.Lrp_yes:
    movl    $1, %eax
    ret
.Lrp_no:
    xorl    %eax, %eax
    ret
    .size   repeatedSubstringPattern, .-repeatedSubstringPattern

    .section .note.GNU-stack,"",@progbits
