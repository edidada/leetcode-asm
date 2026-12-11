# LeetCode 2255. Count Prefixes of a Given String
# int countPrefixes(char **words, int wordsSize, char *s)
# 对每个单词检查它是否是 s 的前缀：逐字符比较，单词先结束则匹配。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = s, 返回值 eax

    .text
    .globl  countPrefixes
    .type   countPrefixes, @function
countPrefixes:
    movq    %rdx, %r10              # 保存 s 指针
    xorl    %eax, %eax              # 匹配计数
    testl   %esi, %esi
    jle     .Lcp_done
    xorl    %ecx, %ecx              # 单词下标

.Lcp_outer:
    movq    (%rdi,%rcx,8), %r8
    xorl    %edx, %edx              # 字符下标

.Lcp_check:
    movb    (%r8,%rdx), %r9b        # 单词字符
    testb   %r9b, %r9b
    jz      .Lcp_match              # 单词已全部匹配
    movb    (%r10,%rdx), %r11b      # s 字符
    cmpb    %r9b, %r11b
    jne     .Lcp_no
    incl    %edx
    jmp     .Lcp_check

.Lcp_match:
    incl    %eax
.Lcp_no:
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lcp_outer

.Lcp_done:
    ret
    .size   countPrefixes, .-countPrefixes

    .section .note.GNU-stack,"",@progbits