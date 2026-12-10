# LeetCode 1897. Redistribute Characters to Make All Strings Equal
# bool makeEqual(char **words, int wordsSize)
# 统计所有字符串中每个字母的总出现次数；每个字母的次数必须能被 wordsSize 整除。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 eax = 0/1

    .text
    .globl  makeEqual
    .type   makeEqual, @function
makeEqual:
    leaq    char_counts(%rip), %r8

    xorl    %eax, %eax
.Lme_zero:
    cmpl    $26, %eax
    jge     .Lme_scan
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lme_zero

.Lme_scan:
    xorl    %r9d, %r9d              # 单词下标
.Lme_word_loop:
    cmpl    %esi, %r9d
    jge     .Lme_check
    movq    (%rdi,%r9,8), %r10
.Lme_char_loop:
    movzbl  (%r10), %eax
    testl   %eax, %eax
    jz      .Lme_next_word
    subl    $97, %eax               # 'a'
    incl    (%r8,%rax,4)
    incq    %r10
    jmp     .Lme_char_loop

.Lme_next_word:
    incl    %r9d
    jmp     .Lme_word_loop

.Lme_check:
    xorl    %r9d, %r9d
.Lme_check_loop:
    cmpl    $26, %r9d
    jge     .Lme_true
    movl    (%r8,%r9,4), %eax
    xorl    %edx, %edx
    divl    %esi                    # edx = count % wordsSize
    testl   %edx, %edx
    jnz     .Lme_false
    incl    %r9d
    jmp     .Lme_check_loop

.Lme_true:
    movl    $1, %eax
    ret

.Lme_false:
    xorl    %eax, %eax
    ret
    .size   makeEqual, .-makeEqual

    .bss
    .align  4
char_counts:
    .zero   104

    .section .note.GNU-stack,"",@progbits