# LeetCode 1816. Truncate Sentence
# char *truncateSentence(char *s, int k)
# 找到第 k 个空格后把它改成字符串结束符。
#
# System V AMD64 ABI: rdi = s, esi = k, 返回值 rax = s

    .text
    .globl  truncateSentence
    .type   truncateSentence, @function
truncateSentence:
    movq    %rdi, %rax
    xorl    %ecx, %ecx              # space count

.Lts_loop:
    movb    (%rdi), %dl
    testb   %dl, %dl
    jz      .Lts_done
    cmpb    $32, %dl                # ' '
    jne     .Lts_next
    incl    %ecx
    cmpl    %esi, %ecx
    je      .Lts_truncate

.Lts_next:
    incq    %rdi
    jmp     .Lts_loop

.Lts_truncate:
    movb    $0, (%rdi)

.Lts_done:
    ret
    .size   truncateSentence, .-truncateSentence

    .section .note.GNU-stack,"",@progbits