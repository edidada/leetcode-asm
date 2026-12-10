# LeetCode 557. Reverse Words in a String III
# char *reverseWords(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 rax = s
# 原地逐词反转，单词之间保留空格

    .text
    .globl  reverseWords
    .type   reverseWords, @function
reverseWords:
    movq    %rdi, %rax
    xorl    %ecx, %ecx              # 下标
.Lrw_outer:
    cmpb    $0, (%rdi,%rcx)
    je      .Lrw_done
    cmpb    $32, (%rdi,%rcx)
    jne     .Lrw_word_start
    incl    %ecx
    jmp     .Lrw_outer
.Lrw_word_start:
    movl    %ecx, %edx              # 单词起点
.Lrw_find_end:
    cmpb    $0, (%rdi,%rdx)
    je      .Lrw_reverse
    cmpb    $32, (%rdi,%rdx)
    je      .Lrw_reverse
    incl    %edx
    jmp     .Lrw_find_end
.Lrw_reverse:
    leal    -1(%rdx), %r8d          # 单词末字符
.Lrw_rev_loop:
    cmpl    %r8d, %ecx
    jge     .Lrw_next_word
    movb    (%rdi,%rcx), %r9b
    movb    (%rdi,%r8), %r10b
    movb    %r10b, (%rdi,%rcx)
    movb    %r9b, (%rdi,%r8)
    incl    %ecx
    decl    %r8d
    jmp     .Lrw_rev_loop
.Lrw_next_word:
    movl    %edx, %ecx
    jmp     .Lrw_outer
.Lrw_done:
    ret
    .size   reverseWords, .-reverseWords

    .section .note.GNU-stack,"",@progbits