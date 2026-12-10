# LeetCode 509. Fibonacci Number
# int fib(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 迭代计算：a = F(0)，b = F(1)，逐轮推进

    .text
    .globl  fib
    .type   fib, @function
fib:
    xorl    %eax, %eax              # a = F(0)
    movl    $1, %edx                # b = F(1)
    movl    %edi, %ecx
.Lfb_loop:
    testl   %ecx, %ecx
    jz      .Lfb_done
    leal    (%rax,%rdx), %r8d
    movl    %edx, %eax
    movl    %r8d, %edx
    decl    %ecx
    jmp     .Lfb_loop
.Lfb_done:
    ret
    .size   fib, .-fib

    .section .note.GNU-stack,"",@progbits