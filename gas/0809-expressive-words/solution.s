# LeetCode 809. Expressive Words
# int expressiveWords(char *s, char **words, int wordsSize)
#
# 按「字符 + 连续长度」分段比较：
# 字符相同；S 段长度不小于单词段长度；且若 S 段长度大于单词段长度，S 段长度必须不小于 3。
#
# System V AMD64 ABI: rdi = s, rsi = words, edx = wordsSize, 返回值 eax

    .text
    .globl  expressiveWords
    .type   expressiveWords, @function
expressiveWords:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    subq    $8, %rsp
    movl    %edx, %r12d
    xorl    %r8d, %r8d              # 可扩展单词数
    xorl    %r9d, %r9d              # 单词下标
.Lew_wl:
    cmpl    %r12d, %r9d
    jge     .Lew_done
    movslq  %r9d, %rax
    movq    (%rsi,%rax,8), %r10
    xorl    %ecx, %ecx              # S 指针
    xorl    %r11d, %r11d            # word 指针
.Lew_seg:
    movzbl  (%r10,%r11), %eax
    testl   %eax, %eax
    jz      .Lew_word_end
    movzbl  (%rdi,%rcx), %ebx
    testl   %ebx, %ebx
    jz      .Lew_next
    cmpl    %ebx, %eax
    jne     .Lew_next
    # 统计 S 段长度 -> edx
    xorl    %edx, %edx
.Lew_s1:
    movzbl  (%rdi,%rcx), %ebx
    cmpl    %eax, %ebx
    jne     .Lew_s1d
    incl    %edx
    incl    %ecx
    jmp     .Lew_s1
.Lew_s1d:
    # 统计 word 段长度 -> ebp
    xorl    %ebp, %ebp
.Lew_w1:
    movzbl  (%r10,%r11), %ebx
    cmpl    %eax, %ebx
    jne     .Lew_w1d
    incl    %ebp
    incl    %r11d
    jmp     .Lew_w1
.Lew_w1d:
    cmpl    %ebp, %edx
    jl      .Lew_next
    je      .Lew_seg
    cmpl    $3, %edx
    jl      .Lew_next
    jmp     .Lew_seg
.Lew_word_end:
    movzbl  (%rdi,%rcx), %ebx
    testl   %ebx, %ebx
    jnz     .Lew_next
    incl    %r8d
.Lew_next:
    incl    %r9d
    jmp     .Lew_wl
.Lew_done:
    movl    %r8d, %eax
    addq    $8, %rsp
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   expressiveWords, .-expressiveWords

    .section .note.GNU-stack,"",@progbits
