# LeetCode 459. Repeated Substring Pattern
# bool repeatedSubstringPattern(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 al
# 枚举周期长度 l：n 能被 l 整除，且所有 i 满足 s[i] == s[i-l]

    .text
    .globl  repeatedSubstringPattern
    .type   repeatedSubstringPattern, @function
repeatedSubstringPattern:
    xorl    %eax, %eax
.Lrsp_slen:
    cmpb    $0, (%rdi,%rax)
    je      .Lrsp_got
    incl    %eax
    jmp     .Lrsp_slen
.Lrsp_got:
    movl    %eax, %r8d              # n
    movl    $1, %ecx                # 周期长度
.Lrsp_outer:
    movl    %ecx, %edx
    shll    $1, %edx
    cmpl    %r8d, %edx
    jg      .Lrsp_no                # 周期不能超过串长的一半
    movl    %r8d, %eax
    xorl    %edx, %edx
    divl    %ecx
    testl   %edx, %edx
    jnz     .Lrsp_next_l
    movl    %ecx, %r9d
.Lrsp_chk:
    cmpl    %r8d, %r9d
    jge     .Lrsp_yes
    movl    %r9d, %r10d
    subl    %ecx, %r10d
    movb    (%rdi,%r9), %al
    cmpb    (%rdi,%r10), %al
    jne     .Lrsp_next_l
    incl    %r9d
    jmp     .Lrsp_chk
.Lrsp_next_l:
    incl    %ecx
    jmp     .Lrsp_outer
.Lrsp_yes:
    movl    $1, %eax
    ret
.Lrsp_no:
    xorl    %eax, %eax
    ret
    .size   repeatedSubstringPattern, .-repeatedSubstringPattern

    .section .note.GNU-stack,"",@progbits