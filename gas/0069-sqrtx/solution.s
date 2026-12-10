# LeetCode 69. Sqrt(x)
# int mySqrt(int x)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = x, 返回值 eax
# 二分最大 r 使 r*r <= x，乘法用 64 位避免溢出

    .text
    .globl  mySqrt
    .type   mySqrt, @function
mySqrt:
    xorl    %r8d, %r8d              # lo = 0
    movl    %edi, %r9d              # hi = x
    movl    %edi, %edx              # x（零扩展成 64 位）
    xorl    %eax, %eax              # answer
.Lsq_loop:
    cmpq    %r9, %r8
    jg      .Lsq_done
    leaq    (%r8,%r9), %r10
    shrq    $1, %r10                # mid
    movq    %r10, %r11
    imulq   %r10, %r11              # mid * mid
    cmpq    %rdx, %r11
    jg      .Lsq_too_big
    movq    %r10, %rax
    leaq    1(%r10), %r8
    jmp     .Lsq_loop
.Lsq_too_big:
    leaq    -1(%r10), %r9
    jmp     .Lsq_loop
.Lsq_done:
    ret
    .size   mySqrt, .-mySqrt

    .section .note.GNU-stack,"",@progbits