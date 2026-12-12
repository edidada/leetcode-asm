# LeetCode 3. Longest Substring Without Repeating Characters
# int lengthOfLongestSubstring(char *s)
#
# 滑动窗口 + 256 项 last[] 记录每个字符上次出现的下标；
# last[c] >= left 时把左端移到 last[c] + 1，每步更新窗口长度。
#
# System V AMD64 ABI: rdi = s

    .text
    .globl lengthOfLongestSubstring
    .type lengthOfLongestSubstring, @function
lengthOfLongestSubstring:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $1024, %rsp

    movq    %rdi, %r12              # s

    movq    %rsp, %rdi              # last[256] 全置 -1
    movq    $-1, %rax
    movl    $128, %ecx
    rep stosq

    xorl    %ebx, %ebx              # i
    xorl    %r13d, %r13d            # left
    xorl    %r14d, %r14d            # best
.Lls_loop:
    movzbl  (%r12,%rbx), %eax
    testb   %al, %al
    je      .Lls_done
    movl    (%rsp,%rax,4), %edx
    cmpl    %r13d, %edx
    jl      .Lls_nolast
    leal    1(%rdx), %r13d
.Lls_nolast:
    movl    %ebx, (%rsp,%rax,4)
    movl    %ebx, %ecx
    subl    %r13d, %ecx
    incl    %ecx
    cmpl    %r14d, %ecx
    jle     .Lls_next
    movl    %ecx, %r14d
.Lls_next:
    incl    %ebx
    jmp     .Lls_loop
.Lls_done:
    movl    %r14d, %eax
    addq    $1024, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size lengthOfLongestSubstring, .-lengthOfLongestSubstring

    .section .note.GNU-stack,"",@progbits
