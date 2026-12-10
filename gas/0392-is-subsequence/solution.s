# LeetCode 392. Is Subsequence
# bool isSubsequence(char *s, char *t)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, rsi = t, 返回值 al
# 双指针：在 t 中按顺序匹配 s 的每个字符

    .text
    .globl  isSubsequence
    .type   isSubsequence, @function
isSubsequence:
.Lis2_loop:
    movb    (%rdi), %al
    testb   %al, %al
    jz      .Lis2_true
.Lis2_scan:
    movb    (%rsi), %dl
    testb   %dl, %dl
    jz      .Lis2_false
    incq    %rsi
    cmpb    %al, %dl
    jne     .Lis2_scan
    incq    %rdi
    jmp     .Lis2_loop
.Lis2_true:
    movl    $1, %eax
    ret
.Lis2_false:
    xorl    %eax, %eax
    ret
    .size   isSubsequence, .-isSubsequence

    .section .note.GNU-stack,"",@progbits