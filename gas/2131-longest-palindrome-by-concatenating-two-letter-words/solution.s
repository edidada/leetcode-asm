# LeetCode 2131. Longest Palindrome by Concatenating Two Letter Words
# int longestPalindrome(char **words, int wordsSize)
# 统计 26x26 的词频。互为反转的两个词可以成对使用（每对贡献 4），
# 同字母词按对使用（每对贡献 4），最后若有剩余可放一个中心（贡献 2）。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize

    .text
    .globl  longestPalindrome
    .type   longestPalindrome, @function
longestPalindrome:
    leaq    word_count(%rip), %r8
    xorl    %ecx, %ecx
.Llp_clear:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $676, %ecx
    jl      .Llp_clear

    xorl    %ecx, %ecx
.Llp_count:
    cmpl    %esi, %ecx
    jge     .Llp_count_done
    movq    (%rdi,%rcx,8), %rdx
    movzbl  (%rdx), %eax
    subl    $97, %eax               # 'a'
    imull   $26, %eax, %eax
    movzbl  1(%rdx), %r9d
    subl    $97, %r9d
    addl    %r9d, %eax
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Llp_count

.Llp_count_done:
    xorl    %eax, %eax              # answer
    xorl    %esi, %esi              # 是否有可用的中心
    xorl    %ecx, %ecx              # a = 0..25

.Llp_outer:
    cmpl    $26, %ecx
    jge     .Llp_done
    xorl    %edx, %edx              # b = 0..25

.Llp_inner:
    cmpl    $26, %edx
    jge     .Llp_next_a
    imull   $26, %ecx, %r9d
    addl    %edx, %r9d
    movl    (%r8,%r9,4), %r10d
    testl   %r10d, %r10d
    jz      .Llp_next_b
    cmpl    %edx, %ecx
    jl      .Llp_next_b             # 只处理 a 不小于 b 的组合
    je      .Llp_same

    # a 大于 b：与 (b, a) 配对，取二者较小值
    imull   $26, %edx, %r11d
    addl    %ecx, %r11d
    movl    (%r8,%r11,4), %r11d
    cmpl    %r10d, %r11d
    cmovg   %r11d, %r10d
    leal    (%rax,%r10,4), %eax
    jmp     .Llp_next_b

.Llp_same:
    # a 等于 b：每对贡献 4，奇数个时可以留一个作中心
    movl    %r10d, %r11d
    shrl    $1, %r10d
    shll    $2, %r10d
    addl    %r10d, %eax
    testl   $1, %r11d
    jz      .Llp_next_b
    movl    $1, %esi

.Llp_next_b:
    incl    %edx
    jmp     .Llp_inner

.Llp_next_a:
    incl    %ecx
    jmp     .Llp_outer

.Llp_done:
    testl   %esi, %esi
    jz      .Llp_ret
    addl    $2, %eax
.Llp_ret:
    ret
    .size   longestPalindrome, .-longestPalindrome

    .bss
    .align  4
word_count:
    .zero   2704

    .section .note.GNU-stack,"",@progbits