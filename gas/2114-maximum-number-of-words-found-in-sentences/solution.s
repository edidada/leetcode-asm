# LeetCode 2114. Maximum Number of Words Found in Sentences
# int mostWordsFound(char **sentences, int sentencesSize)
# 每个句子的单词数等于空格数加 1，遍历所有句子取最大值。
#
# System V AMD64 ABI: rdi = sentences, esi = sentencesSize, 返回值 eax

    .text
    .globl  mostWordsFound
    .type   mostWordsFound, @function
mostWordsFound:
    xorl    %eax, %eax              # best = 0
    testl   %esi, %esi
    jle     .Lmw_done
    xorl    %ecx, %ecx              # i

.Lmw_outer:
    movq    (%rdi,%rcx,8), %r8      # sentences[i]
    movl    $1, %edx                # words = 1

.Lmw_inner:
    movb    (%r8), %r9b
    testb   %r9b, %r9b
    jz      .Lmw_inner_done
    cmpb    $32, %r9b               # ' '
    jne     .Lmw_next_char
    incl    %edx                    # 遇到空格，单词数加一
.Lmw_next_char:
    incq    %r8
    jmp     .Lmw_inner

.Lmw_inner_done:
    cmpl    %eax, %edx
    jle     .Lmw_next_sentence
    movl    %edx, %eax              # 更新最大值
.Lmw_next_sentence:
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lmw_outer

.Lmw_done:
    ret
    .size   mostWordsFound, .-mostWordsFound

    .section .note.GNU-stack,"",@progbits