# LeetCode 2311. Longest Binary Subsequence Less Than or Equal to K
# int longestSubsequence(char *s, int k)
# 从右往左贪心：
# - 每个 '0' 都可以选，选它不会增加二进制数值；
# - 对每个 '1'，若它右边已选了 zeros + ones 个字符，位权是 2^(zeros+ones)，
#   只有该位权不超过剩余 k 时才选它。k <= 1e9 < 2^30，指数超过 30 直接跳过。
#
# System V AMD64 ABI: rdi = s, esi = k, 返回值 eax

    .text
    .globl  longestSubsequence
    .type   longestSubsequence, @function
longestSubsequence:
    xorl    %ecx, %ecx
.Lls_len:
    cmpb    $0, (%rdi,%rcx)
    je      .Lls_len_done
    incl    %ecx
    jmp     .Lls_len

.Lls_len_done:
    xorl    %r8d, %r8d              # 已选 0 的个数
    xorl    %r9d, %r9d              # 已选 1 的个数
    movl    %ecx, %r10d
    decl    %r10d                   # i = n - 1

.Lls_loop:
    testl   %r10d, %r10d
    js      .Lls_done
    cmpb    $48, (%rdi,%r10)        # '0'
    jne     .Lls_one
    incl    %r8d
    jmp     .Lls_next

.Lls_one:
    movl    %r8d, %eax
    addl    %r9d, %eax              # 右边已选字符数
    cmpl    $30, %eax
    ja      .Lls_next               # 位权必然大于 k
    movq    $1, %r11
    movb    %al, %cl
    shlq    %cl, %r11               # weight = 2^(zeros + ones)
    cmpq    %rsi, %r11
    ja      .Lls_next
    subq    %r11, %rsi
    incl    %r9d

.Lls_next:
    decl    %r10d
    jmp     .Lls_loop

.Lls_done:
    movl    %r8d, %eax
    addl    %r9d, %eax
    ret
    .size   longestSubsequence, .-longestSubsequence

    .section .note.GNU-stack,"",@progbits