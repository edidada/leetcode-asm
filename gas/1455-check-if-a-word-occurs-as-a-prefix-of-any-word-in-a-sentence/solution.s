# LeetCode 1455. Check If a Word Occurs As a Prefix of Any Word in a Sentence
# int isPrefixOfWord(char *sentence, char *searchWord)
# 按空格拆分句子，逐词检查 searchWord 是否为前缀，返回第一个匹配的 1-based 下标。
#
# System V AMD64 ABI: rdi = sentence, rsi = searchWord, 返回值 eax

    .text
    .globl  isPrefixOfWord
    .type   isPrefixOfWord, @function
isPrefixOfWord:
    xorl    %r10d, %r10d            # 单词序号
.Lip_loop:
    movzbl  (%rdi), %edx
    testb   %dl, %dl
    jz      .Lip_not_found
    cmpb    $32, %dl                # ' '
    jne     .Lip_word_start
    incq    %rdi
    jmp     .Lip_loop
.Lip_word_start:
    incl    %r10d
    movq    %rdi, %r8               # 当前单词游标
    movq    %rsi, %r9               # searchWord 游标
.Lip_compare:
    movzbl  (%r9), %edx
    testb   %dl, %dl
    jz      .Lip_found
    movzbl  (%r8), %ecx
    cmpb    %dl, %cl
    jne     .Lip_skip_word
    incq    %r8
    incq    %r9
    jmp     .Lip_compare
.Lip_skip_word:
    movzbl  (%rdi), %edx
    testb   %dl, %dl
    jz      .Lip_not_found
    cmpb    $32, %dl
    je      .Lip_loop
    incq    %rdi
    jmp     .Lip_skip_word
.Lip_found:
    movl    %r10d, %eax
    ret
.Lip_not_found:
    movl    $-1, %eax
    ret
    .size   isPrefixOfWord, .-isPrefixOfWord

    .section .note.GNU-stack,"",@progbits