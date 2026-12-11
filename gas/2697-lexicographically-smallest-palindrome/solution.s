# LeetCode 2697. Lexicographically Smallest Palindrome
# char *makeSmallestPalindrome(char *s)
# 双指针把每一对字符都改成两者中较小的那个。
#
# System V AMD64 ABI: rdi = s, 返回值 rax = s

    .text
    .globl  makeSmallestPalindrome
    .type   makeSmallestPalindrome, @function
makeSmallestPalindrome:
    movq    %rdi, %rax
    xorl    %ecx, %ecx
.Lmsp_find_end:
    cmpb    $0, (%rdi,%rcx)
    je      .Lmsp_setup
    incl    %ecx
    jmp     .Lmsp_find_end
.Lmsp_setup:
    decl    %ecx
    xorl    %edx, %edx
.Lmsp_loop:
    cmpl    %ecx, %edx
    jge     .Lmsp_done
    movzbl  (%rdi,%rdx), %r8d
    movzbl  (%rdi,%rcx), %r9d
    cmpb    %r9b, %r8b
    jbe     .Lmsp_left_smaller
    movb    %r9b, (%rdi,%rdx)
    jmp     .Lmsp_next
.Lmsp_left_smaller:
    movb    %r8b, (%rdi,%rcx)
.Lmsp_next:
    incl    %edx
    decl    %ecx
    jmp     .Lmsp_loop
.Lmsp_done:
    ret
    .size   makeSmallestPalindrome, .-makeSmallestPalindrome

    .section .note.GNU-stack,"",@progbits