# LeetCode 2942. Find Words Containing Character
# int *findWordsContaining(char **words, int wordsSize, char x, int *returnSize)
# 逐个单词扫描，若包含字符 x 就把单词下标写入静态结果数组。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, dl = x, rcx = returnSize

    .text
    .globl  findWordsContaining
    .type   findWordsContaining, @function
findWordsContaining:
    movq    %rcx, %r11              # returnSize
    leaq    containing_result(%rip), %r8
    xorl    %r9d, %r9d              # count
    xorl    %eax, %eax              # word index

.Lfwc_word_loop:
    cmpl    %esi, %eax
    jge     .Lfwc_done
    movq    (%rdi,%rax,8), %r10     # words[i]

.Lfwc_scan:
    movzbl  (%r10), %ecx
    testb   %cl, %cl
    jz      .Lfwc_next_word
    cmpb    %dl, %cl
    je      .Lfwc_found
    incq    %r10
    jmp     .Lfwc_scan

.Lfwc_found:
    movl    %eax, (%r8,%r9,4)
    incl    %r9d

.Lfwc_next_word:
    incl    %eax
    jmp     .Lfwc_word_loop

.Lfwc_done:
    movl    %r9d, (%r11)
    movq    %r8, %rax
    ret
    .size   findWordsContaining, .-findWordsContaining

    .bss
    .align  4
containing_result:
    .zero   4000

    .section .note.GNU-stack,"",@progbits