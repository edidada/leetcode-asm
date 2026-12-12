# LeetCode 29. Divide Two Integers
# int divide(int dividend, int divisor)
#
# 取两个操作数的绝对值放进 64 位寄存器（这样 INT_MIN 也不会溢出），
# 用「b << 31 逐步右移」的移位减法贪心求商，再按符号还原；
# 正数结果超过 INT_MAX 时钳制为 INT_MAX（即 INT_MIN / -1 的情形）。
#
# System V AMD64 ABI: edi = dividend, esi = divisor

    .text
    .globl divide
    .type divide, @function
divide:
    movl    %edi, %r8d              # 符号 = dividend ^ divisor
    xorl    %esi, %r8d

    movslq  %edi, %rax              # a = |dividend|
    testq   %rax, %rax
    jns     .Ldv_a_ok
    negq    %rax
.Ldv_a_ok:
    movslq  %esi, %r10              # b = |divisor|
    testq   %r10, %r10
    jns     .Ldv_b_ok
    negq    %r10
.Ldv_b_ok:

    movq    %rax, %r11              # 余数
    xorl    %r9d, %r9d              # 商
    movq    %r10, %rdx
    shlq    $31, %rdx               # cur = b << 31
    movl    $31, %ecx
.Ldv_shift:
    cmpq    %rdx, %r11
    jb      .Ldv_skip
    subq    %rdx, %r11
    movq    $1, %rax
    shlq    %cl, %rax
    orq     %rax, %r9
.Ldv_skip:
    shrq    $1, %rdx
    decl    %ecx
    jns     .Ldv_shift

    testl   %r8d, %r8d
    js      .Ldv_negative
    cmpq    $2147483647, %r9        # 只有正数结果需要钳制
    jle     .Ldv_ret
    movl    $2147483647, %r9d
    jmp     .Ldv_ret
.Ldv_negative:
    negq    %r9                     # |q| <= 2^31，负数不会越界
.Ldv_ret:
    movl    %r9d, %eax
    ret
    .size divide, .-divide

    .section .note.GNU-stack,"",@progbits
