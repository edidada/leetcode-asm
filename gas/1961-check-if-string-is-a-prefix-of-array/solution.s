# LeetCode 1961. Check If String Is a Prefix of Array
# bool isPrefixString(char *s, char **words, int wordsSize)
# 按顺序拼接 words，同时与 s 比较；s 必须在某个单词结束处恰好结束。
#
# System V AMD64 ABI: rdi = s, rsi = words, edx = wordsSize, 返回值 eax

    .text
    .globl  isPrefixString
    .type   isPrefixString, @function
isPrefixString:
    xorl    %ecx, %ecx              # word index = 0

.Lip_word_loop:
    cmpl    %edx, %ecx
    jge     .Lip_after_words
    cmpb    $0, (%rdi)
    je      .Lip_true               # s 在单词边界结束
    movq    (%rsi,%rcx,8), %r8

.Lip_char_loop:
    movb    (%r8), %al
    testb   %al, %al
    jz      .Lip_word_done
    cmpb    $0, (%rdi)
    je      .Lip_false              # s 在单词中间结束
    cmpb    (%rdi), %al
    jne     .Lip_false
    incq    %r8
    incq    %rdi
    jmp     .Lip_char_loop

.Lip_word_done:
    cmpb    $0, (%rdi)
    je      .Lip_true
    incl    %ecx
    jmp     .Lip_word_loop

.Lip_after_words:
    cmpb    $0, (%rdi)
    sete    %al
    movzbl  %al, %eax
    ret

.Lip_true:
    movl    $1, %eax
    ret

.Lip_false:
    xorl    %eax, %eax
    ret
    .size   isPrefixString, .-isPrefixString

    .section .note.GNU-stack,"",@progbits