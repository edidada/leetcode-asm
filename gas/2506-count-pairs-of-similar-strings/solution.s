# LeetCode 2506. Count Pairs Of Similar Strings
# int similarPairs(char **words, int wordsSize)
# 两个字符串相似当且仅当它们去重后的字母集合相同。
# 用 26 位掩码表示每个单词的字母集合，再统计掩码相同的无序对数量。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 eax

    .text
    .globl  similarPairs
    .type   similarPairs, @function
similarPairs:
    pushq   %rbx

    leaq    sp_masks(%rip), %rbx
    xorl    %r9d, %r9d              # 单词下标
.Lsp_build:
    cmpl    %esi, %r9d
    jge     .Lsp_compare_init
    movq    (%rdi,%r9,8), %r10
    xorl    %r11d, %r11d            # 字母集合掩码
    xorl    %ecx, %ecx
.Lsp_char:
    movzbl  (%r10,%rcx), %eax
    testb   %al, %al
    jz      .Lsp_store
    subl    $97, %eax               # 'a'
    btsl    %eax, %r11d             # 置位
    incl    %ecx
    jmp     .Lsp_char
.Lsp_store:
    movl    %r11d, (%rbx,%r9,4)
    incl    %r9d
    jmp     .Lsp_build

.Lsp_compare_init:
    xorl    %r8d, %r8d              # 答案
    xorl    %r9d, %r9d              # i
.Lsp_outer:
    cmpl    %esi, %r9d
    jge     .Lsp_done
    leal    1(%r9), %r10d           # j
.Lsp_inner:
    cmpl    %esi, %r10d
    jge     .Lsp_next_i
    movl    (%rbx,%r9,4), %eax
    cmpl    (%rbx,%r10,4), %eax
    jne     .Lsp_next_j
    incl    %r8d
.Lsp_next_j:
    incl    %r10d
    jmp     .Lsp_inner
.Lsp_next_i:
    incl    %r9d
    jmp     .Lsp_outer
.Lsp_done:
    movl    %r8d, %eax
    popq    %rbx
    ret
    .size   similarPairs, .-similarPairs

    .bss
    .align  4
sp_masks:
    .zero   1024

    .section .note.GNU-stack,"",@progbits