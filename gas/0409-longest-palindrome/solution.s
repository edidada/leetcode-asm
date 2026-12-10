# LeetCode 409. Longest Palindrome
# int longestPalindrome(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 eax
# 偶数次数全部可用，若存在奇数次数字符还能在中心放一个

    .text
    .globl  longestPalindrome
    .type   longestPalindrome, @function
longestPalindrome:
    leaq    palindrome_counts(%rip), %r8
    xorl    %ecx, %ecx
.Llp_zero:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $128, %ecx
    jl      .Llp_zero
.Llp_scan:
    movzbl  (%rdi), %eax
    testb   %al, %al
    jz      .Llp_sum_start
    incl    (%r8,%rax,4)
    incq    %rdi
    jmp     .Llp_scan
.Llp_sum_start:
    xorl    %eax, %eax              # 长度
    xorl    %edx, %edx              # 奇数标记
    xorl    %ecx, %ecx
.Llp_sum:
    cmpl    $128, %ecx
    jge     .Llp_done
    movl    (%r8,%rcx,4), %r9d
    testl   %r9d, %r9d
    jz      .Llp_next
    movl    %r9d, %r10d
    andl    $-2, %r10d              # c & ~1
    addl    %r10d, %eax
    testl   $1, %r9d
    jz      .Llp_next
    movl    $1, %edx
.Llp_next:
    incl    %ecx
    jmp     .Llp_sum
.Llp_done:
    addl    %edx, %eax
    ret
    .size   longestPalindrome, .-longestPalindrome

    .bss
    .align  4
palindrome_counts:
    .zero   512

    .section .note.GNU-stack,"",@progbits