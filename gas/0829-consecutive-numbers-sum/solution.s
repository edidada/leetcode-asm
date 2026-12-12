# LeetCode 829. Consecutive Numbers Sum
# int consecutiveNumbersSum(int n)
#
# N 能表示成连续正整数之和的方案数 = N 的奇因子个数。
# 先把 2 的因子全部除掉，再统计约数个数。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  consecutiveNumbersSum
    .type   consecutiveNumbersSum, @function
consecutiveNumbersSum:
    movl    %edi, %eax
    testl   %eax, %eax
    jle     .Lcns_zero
.Lcns_even:
    testl   $1, %eax
    jnz     .Lcns_odd
    shrl    $1, %eax
    jmp     .Lcns_even
.Lcns_odd:
    xorl    %r8d, %r8d              # 约数个数
    movl    $1, %ecx
.Lcns_divl:
    movl    %ecx, %edx
    imull   %ecx, %edx              # i*i
    cmpl    %eax, %edx
    jg      .Lcns_done
    movl    %eax, %r9d
    xorl    %edx, %edx
    divl    %ecx
    testl   %edx, %edx
    jnz     .Lcns_next
    incl    %r8d                    # i 是约数
    # 商 != i 时再加一个
    cmpl    %ecx, %eax
    je      .Lcns_next
    incl    %r8d
.Lcns_next:
    movl    %r9d, %eax
    incl    %ecx
    jmp     .Lcns_divl
.Lcns_done:
    movl    %r8d, %eax
    ret
.Lcns_zero:
    xorl    %eax, %eax
    ret
    .size   consecutiveNumbersSum, .-consecutiveNumbersSum

    .section .note.GNU-stack,"",@progbits
