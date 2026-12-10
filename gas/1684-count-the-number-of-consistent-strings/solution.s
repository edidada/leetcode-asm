# LeetCode 1684. Count the Number of Consistent Strings
# int countConsistentStrings(char *allowed, char **words, int wordsSize)
# 先建立 allowed 字母表，再检查每个单词的所有字符。
#
# System V AMD64 ABI: rdi = allowed, rsi = words, edx = wordsSize

    .text
    .globl  countConsistentStrings
    .type   countConsistentStrings, @function
countConsistentStrings:
    leaq    allowed_table(%rip), %r8
    xorl    %ecx, %ecx
.Lcc_zero:
    movb    $0, (%r8,%rcx)
    incl    %ecx
    cmpl    $26, %ecx
    jl      .Lcc_zero

.Lcc_scan_allowed:
    movzbl  (%rdi), %r11d
    testb   %r11b, %r11b
    jz      .Lcc_words_start
    subl    $97, %r11d              # 'a'
    movb    $1, (%r8,%r11)
    incq    %rdi
    jmp     .Lcc_scan_allowed

.Lcc_words_start:
    xorl    %eax, %eax              # consistent count
    xorl    %ecx, %ecx              # word index

.Lcc_outer:
    cmpl    %edx, %ecx
    jge     .Lcc_done
    movq    (%rsi,%rcx,8), %r9

.Lcc_inner:
    movzbl  (%r9), %r11d
    testb   %r11b, %r11b
    jz      .Lcc_good
    subl    $97, %r11d
    cmpb    $0, (%r8,%r11)
    je      .Lcc_bad
    incq    %r9
    jmp     .Lcc_inner

.Lcc_good:
    incl    %eax
.Lcc_bad:
    incl    %ecx
    jmp     .Lcc_outer

.Lcc_done:
    ret
    .size   countConsistentStrings, .-countConsistentStrings

    .bss
allowed_table:
    .zero   26

    .section .note.GNU-stack,"",@progbits