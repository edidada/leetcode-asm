# LeetCode 2000. Reverse Prefix of Word
# char *reversePrefix(char *word, char ch)
# 找到 ch 第一次出现的位置，原地反转从开头到该位置的一段。
#
# System V AMD64 ABI: rdi = word, esi = ch, 返回值 rax

    .text
    .globl  reversePrefix
    .type   reversePrefix, @function
reversePrefix:
    xorl    %ecx, %ecx              # 查找下标

.Lrp_find:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Lrp_not_found
    cmpb    %sil, %al
    je      .Lrp_reverse
    incl    %ecx
    jmp     .Lrp_find

.Lrp_reverse:
    xorl    %edx, %edx              # left = 0
.Lrp_rev_loop:
    cmpl    %ecx, %edx
    jge     .Lrp_done
    movb    (%rdi,%rdx), %al
    movb    (%rdi,%rcx), %r8b
    movb    %r8b, (%rdi,%rdx)
    movb    %al, (%rdi,%rcx)
    incl    %edx
    decl    %ecx
    jmp     .Lrp_rev_loop

.Lrp_done:
.Lrp_not_found:
    movq    %rdi, %rax
    ret
    .size   reversePrefix, .-reversePrefix

    .section .note.GNU-stack,"",@progbits