# LeetCode 2185. Counting Words With a Given Prefix
# int prefixCount(char **words, int wordsSize, char *pref)
# 对每个单词逐字符与 pref 比较，pref 先结束时说明匹配。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = pref, 返回值 eax

    .text
    .globl  prefixCount
    .type   prefixCount, @function
prefixCount:
    movq    %rdx, %r10              # 保存 pref 指针
    xorl    %eax, %eax              # 匹配计数
    testl   %esi, %esi
    jle     .Lpc_done
    xorl    %ecx, %ecx              # 单词下标

.Lpc_outer:
    movq    (%rdi,%rcx,8), %r8
    xorl    %edx, %edx              # 字符下标

.Lpc_check:
    movb    (%r10,%rdx), %r9b       # pref 字符
    testb   %r9b, %r9b
    jz      .Lpc_match              # pref 已结束
    movb    (%r8,%rdx), %r11b       # 单词字符
    cmpb    %r9b, %r11b
    jne     .Lpc_no
    incl    %edx
    jmp     .Lpc_check

.Lpc_match:
    incl    %eax
.Lpc_no:
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lpc_outer

.Lpc_done:
    ret
    .size   prefixCount, .-prefixCount

    .section .note.GNU-stack,"",@progbits