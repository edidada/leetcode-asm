# LeetCode 2744. Find Maximum Number of String Pairs
# int maximumNumberOfStringPairs(char **words, int wordsSize)
# 枚举所有 i < j，若 words[i] 与 words[j] 互为反转（长度为 2）则计数。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 eax

    .text
    .globl  maximumNumberOfStringPairs
    .type   maximumNumberOfStringPairs, @function
maximumNumberOfStringPairs:
    xorl    %eax, %eax              # 配对数
    xorl    %ecx, %ecx              # i

.Lmsp_outer:
    cmpl    %esi, %ecx
    jge     .Lmsp_done
    movq    (%rdi,%rcx,8), %r8      # words[i]
    movl    %ecx, %edx
    incl    %edx                    # j = i + 1

.Lmsp_inner:
    cmpl    %esi, %edx
    jge     .Lmsp_next_i
    movq    (%rdi,%rdx,8), %r9      # words[j]
    movzbl  (%r8), %r10d
    cmpb    1(%r9), %r10b
    jne     .Lmsp_next_j
    movzbl  1(%r8), %r10d
    cmpb    (%r9), %r10b
    jne     .Lmsp_next_j
    incl    %eax
.Lmsp_next_j:
    incl    %edx
    jmp     .Lmsp_inner

.Lmsp_next_i:
    incl    %ecx
    jmp     .Lmsp_outer

.Lmsp_done:
    ret
    .size   maximumNumberOfStringPairs, .-maximumNumberOfStringPairs

    .section .note.GNU-stack,"",@progbits