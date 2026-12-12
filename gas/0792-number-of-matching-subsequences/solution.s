# LeetCode 792. Number of Matching Subsequences
# int numMatchingSubseq(char *s, char **words, int wordsSize)
#
# 对每个 word 双指针扫描：在 s 中顺序匹配每个字符。
#
# System V AMD64 ABI: rdi = s, rsi = words, edx = wordsSize, 返回值 eax

    .text
    .globl  numMatchingSubseq
    .type   numMatchingSubseq, @function
numMatchingSubseq:
    pushq   %rbx
    xorl    %r8d, %r8d              # 计数
    xorl    %r9d, %r9d              # word 下标
.Lnm_wl:
    cmpl    %edx, %r9d
    jge     .Lnm_done
    movslq  %r9d, %rax
    movq    (%rsi,%rax,8), %r10     # word
    xorl    %ecx, %ecx              # s 指针
    xorl    %r11d, %r11d            # word 指针
.Lnm_chk:
    movzbl  (%r10,%r11), %eax
    testl   %eax, %eax
    jz      .Lnm_match
.Lnm_scan:
    movzbl  (%rdi,%rcx), %ebx
    testl   %ebx, %ebx
    jz      .Lnm_next
    incl    %ecx
    cmpl    %eax, %ebx
    jne     .Lnm_scan
    incl    %r11d
    jmp     .Lnm_chk
.Lnm_match:
    incl    %r8d
.Lnm_next:
    incl    %r9d
    jmp     .Lnm_wl
.Lnm_done:
    movl    %r8d, %eax
    popq    %rbx
    ret
    .size   numMatchingSubseq, .-numMatchingSubseq

    .section .note.GNU-stack,"",@progbits
