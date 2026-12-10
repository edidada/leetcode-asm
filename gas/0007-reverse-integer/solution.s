# LeetCode 7. Reverse Integer
# int reverse(int x)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = x, 返回值 eax
# 64 位累加器逐位反转，最后检查 int32 溢出

    .text
    .globl  reverse
    .type   reverse, @function
reverse:
    movslq  %edi, %r8               # value = x（64 位）
    xorl    %r9d, %r9d              # result = 0
    movl    $10, %r10d
.Lrev_digit:
    testq   %r8, %r8
    jz      .Lrev_range
    movq    %r8, %rax
    cqto
    idivq   %r10                    # rax = value / 10, rdx = value % 10
    movq    %rax, %r8
    imulq   $10, %r9, %r9
    addq    %rdx, %r9
    jmp     .Lrev_digit
.Lrev_range:
    movq    $2147483647, %rax
    cmpq    %rax, %r9
    jg      .Lrev_overflow
    movq    $-2147483648, %rax
    cmpq    %rax, %r9
    jl      .Lrev_overflow
    movl    %r9d, %eax
    ret
.Lrev_overflow:
    xorl    %eax, %eax
    ret
    .size   reverse, .-reverse

    .section .note.GNU-stack,"",@progbits