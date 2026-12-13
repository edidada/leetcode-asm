# LeetCode 680. Valid Palindrome II
# bool validPalindrome(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 双指针比较，第一次不等时分别尝试跳过左字符或右字符。

    .text
    .globl  validPalindrome
    .type   validPalindrome, @function
validPalindrome:
    xorl    %ecx, %ecx
.Lvp_len:
    cmpb    $0, (%rdi,%rcx)
    je      .Lvp_lend
    incl    %ecx
    jmp     .Lvp_len
.Lvp_lend:
    xorl    %esi, %esi
    leal    -1(%rcx), %edx
.Lvp_main:
    cmpl    %edx, %esi
    jge     .Lvp_yes
    movb    (%rdi,%rsi), %al
    cmpb    (%rdi,%rdx), %al
    jne     .Lvp_skip
    incl    %esi
    decl    %edx
    jmp     .Lvp_main
.Lvp_skip:
    movl    %esi, %r8d
    movl    %edx, %r9d
    leal    1(%r8), %esi
    movl    %r9d, %edx
    call    .Lvp_chk
    testl   %eax, %eax
    jnz     .Lvp_yes
    movl    %r8d, %esi
    leal    -1(%r9), %edx
    call    .Lvp_chk
    testl   %eax, %eax
    jnz     .Lvp_yes
    xorl    %eax, %eax
    ret
.Lvp_chk:
    cmpl    %edx, %esi
    jge     .Lvp_ok
    movb    (%rdi,%rsi), %al
    cmpb    (%rdi,%rdx), %al
    jne     .Lvp_bad
    incl    %esi
    decl    %edx
    jmp     .Lvp_chk
.Lvp_ok:
    movl    $1, %eax
    ret
.Lvp_bad:
    xorl    %eax, %eax
    ret
.Lvp_yes:
    movl    $1, %eax
    ret
    .size   validPalindrome, .-validPalindrome

    .section .note.GNU-stack,"",@progbits
