# LeetCode 557. Reverse Words in a String III
# char *reverseWords(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 原地逐词双指针翻转，单词之间保持单个空格。

    .text
    .globl  reverseWords
    .type   reverseWords, @function
reverseWords:
    movq    %rdi, %r8
    xorl    %ecx, %ecx
.Lrw_loop:
.Lrw_sp:
    cmpb    $32, (%r8,%rcx)
    jne     .Lrw_spd
    incl    %ecx
    jmp     .Lrw_sp
.Lrw_spd:
    cmpb    $0, (%r8,%rcx)
    je      .Lrw_done
    movl    %ecx, %r9d
.Lrw_w:
    cmpb    $0, (%r8,%rcx)
    je      .Lrw_wd
    cmpb    $32, (%r8,%rcx)
    je      .Lrw_wd
    incl    %ecx
    jmp     .Lrw_w
.Lrw_wd:
    leal    -1(%rcx), %r10d
.Lrw_rev:
    cmpl    %r10d, %r9d
    jge     .Lrw_loop
    movb    (%r8,%r9), %al
    movb    (%r8,%r10), %dl
    movb    %dl, (%r8,%r9)
    movb    %al, (%r8,%r10)
    incl    %r9d
    decl    %r10d
    jmp     .Lrw_rev
.Lrw_done:
    movq    %rdi, %rax
    ret
    .size   reverseWords, .-reverseWords

    .section .note.GNU-stack,"",@progbits
