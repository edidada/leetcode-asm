# LeetCode 1768. Merge Strings Alternately
# char *mergeAlternately(char *word1, char *word2)
# 交替取两个字符串的字符放入静态缓冲区，再把较长字符串的剩余部分追加到末尾。
#
# System V AMD64 ABI: rdi = word1, rsi = word2, 返回值 rax = 结果缓冲区

    .text
    .globl  mergeAlternately
    .type   mergeAlternately, @function
mergeAlternately:
    leaq    merge_buffer(%rip), %r8
    xorl    %ecx, %ecx              # 输出下标

.Lma_loop:
    movb    (%rdi), %al
    testb   %al, %al
    jz      .Lma_copy_word2
    movb    (%rsi), %dl
    testb   %dl, %dl
    jz      .Lma_copy_word1
    movb    %al, (%r8,%rcx)
    movb    %dl, 1(%r8,%rcx)
    addl    $2, %ecx
    incq    %rdi
    incq    %rsi
    jmp     .Lma_loop

.Lma_copy_word1:
    movb    (%rdi), %al
    testb   %al, %al
    jz      .Lma_done
    movb    %al, (%r8,%rcx)
    incq    %rdi
    incl    %ecx
    jmp     .Lma_copy_word1

.Lma_copy_word2:
    movb    (%rsi), %al
    testb   %al, %al
    jz      .Lma_done
    movb    %al, (%r8,%rcx)
    incq    %rsi
    incl    %ecx
    jmp     .Lma_copy_word2

.Lma_done:
    movb    $0, (%r8,%rcx)
    movq    %r8, %rax
    ret
    .size   mergeAlternately, .-mergeAlternately

    .bss
merge_buffer:
    .zero   256

    .section .note.GNU-stack,"",@progbits