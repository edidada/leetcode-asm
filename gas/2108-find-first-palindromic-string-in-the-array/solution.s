# LeetCode 2108. Find First Palindromic String in the Array
# char *firstPalindrome(char **words, int wordsSize)
# 按顺序检查每个单词，用双指针判断是否回文，返回第一个回文串；
# 若不存在则返回指向空字符串的静态指针。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 rax

    .text
    .globl  firstPalindrome
    .type   firstPalindrome, @function
firstPalindrome:
    xorl    %ecx, %ecx              # 单词下标
.Lfp_outer:
    cmpl    %esi, %ecx
    jge     .Lfp_none
    movq    (%rdi,%rcx,8), %r8      # 当前单词指针

    xorl    %edx, %edx              # 求长度
.Lfp_len:
    cmpb    $0, (%r8,%rdx)
    je      .Lfp_check
    incl    %edx
    jmp     .Lfp_len

.Lfp_check:
    xorl    %eax, %eax              # 左指针
    leal    -1(%rdx), %r9d          # 右指针
.Lfp_pal:
    cmpl    %r9d, %eax
    jge     .Lfp_found
    movb    (%r8,%rax), %r10b
    cmpb    (%r8,%r9), %r10b
    jne     .Lfp_next
    incl    %eax
    decl    %r9d
    jmp     .Lfp_pal

.Lfp_found:
    movq    %r8, %rax
    ret

.Lfp_next:
    incl    %ecx
    jmp     .Lfp_outer

.Lfp_none:
    leaq    first_palindrome_empty(%rip), %rax
    ret
    .size   firstPalindrome, .-firstPalindrome

    .section .rodata
first_palindrome_empty:
    .zero   1

    .section .note.GNU-stack,"",@progbits