# LeetCode 397. Integer Replacement
# int integerReplacement(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 贪心位运算：偶数除 2；奇数在 n%4==1（或 n==3）时减一，否则加一

    .text
    .globl  integerReplacement
    .type   integerReplacement, @function
integerReplacement:
    movl    %edi, %r8d              # 用 64 位做 +1，避免 INT_MAX 溢出
    xorl    %eax, %eax
.Lir_loop:
    cmpq    $1, %r8
    je      .Lir_done
    testb   $1, %r8b
    jz      .Lir_even
    cmpq    $3, %r8
    je      .Lir_dec
    movq    %r8, %r9
    andq    $3, %r9
    cmpq    $1, %r9
    je      .Lir_dec
    incq    %r8
    jmp     .Lir_step
.Lir_dec:
    decq    %r8
    jmp     .Lir_step
.Lir_even:
    shrq    $1, %r8
.Lir_step:
    incl    %eax
    jmp     .Lir_loop
.Lir_done:
    ret
    .size   integerReplacement, .-integerReplacement

    .section .note.GNU-stack,"",@progbits