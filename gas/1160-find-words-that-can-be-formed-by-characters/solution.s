# LeetCode 1160. Find Words That Can Be Formed by Characters
# int countCharacters(char **words, int wordsSize, char *chars)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = words, esi = wordsSize, rdx = chars
# 统计 chars 的字母频次；每个单词单独计数，全程不超限则累加其长度

    .text
    .globl  countCharacters
    .type   countCharacters, @function
countCharacters:
    subq    $64, %rsp
    # [rsp]     : chars 的 26 个字母计数
    # [rsp + 32]: 当前单词的 26 个字母计数
    xorl    %eax, %eax
.Lcc_clear_base:
    cmpl    $26, %eax
    jge     .Lcc_build_base
    movb    $0, (%rsp,%rax)
    incl    %eax
    jmp     .Lcc_clear_base
.Lcc_build_base:
    movq    %rdx, %r10
.Lcc_build_loop:
    movzbl  (%r10), %eax
    testb   %al, %al
    jz      .Lcc_words_init
    subl    $97, %eax               # - 'a'
    incb    (%rsp,%rax)
    incq    %r10
    jmp     .Lcc_build_loop
.Lcc_words_init:
    xorl    %r8d, %r8d              # 结果
    xorl    %r9d, %r9d              # 单词下标
.Lcc_words:
    cmpl    %esi, %r9d
    jge     .Lcc_done
    movq    (%rdi,%r9,8), %r10
    xorl    %eax, %eax
.Lcc_clear_word:
    cmpl    $26, %eax
    jge     .Lcc_scan_init
    movb    $0, 32(%rsp,%rax)
    incl    %eax
    jmp     .Lcc_clear_word
.Lcc_scan_init:
    xorl    %r11d, %r11d            # 单词长度
.Lcc_scan:
    movzbl  (%r10), %eax
    testb   %al, %al
    jz      .Lcc_verify_init
    subl    $97, %eax
    incb    32(%rsp,%rax)
    incl    %r11d
    incq    %r10
    jmp     .Lcc_scan
.Lcc_verify_init:
    xorl    %ecx, %ecx
.Lcc_verify:
    cmpl    $26, %ecx
    jge     .Lcc_accept
    movzbl  32(%rsp,%rcx), %eax
    movzbl  (%rsp,%rcx), %edx
    cmpl    %edx, %eax
    jg      .Lcc_reject             # 某字母超量
    incl    %ecx
    jmp     .Lcc_verify
.Lcc_accept:
    addl    %r11d, %r8d
.Lcc_reject:
    incl    %r9d
    jmp     .Lcc_words
.Lcc_done:
    movl    %r8d, %eax
    addq    $64, %rsp
    ret
    .size   countCharacters, .-countCharacters

    .section .note.GNU-stack,"",@progbits