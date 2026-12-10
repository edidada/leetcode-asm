# LeetCode 50. Pow(x, n)
# double myPow(double x, int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# xmm0 = x, edi = n，返回值 xmm0
# 指数取 64 位绝对值后做二进制快速幂

    .text
    .globl  myPow
    .type   myPow, @function
myPow:
    movslq  %edi, %rax
    testq   %rax, %rax
    jns     .Lpow_positive
    negq    %rax                    # n = -n（INT_MIN 也不溢出）
    movsd   pow_one(%rip), %xmm1
    divsd   %xmm0, %xmm1            # 1.0 / x
    movsd   %xmm1, %xmm0
.Lpow_positive:
    movsd   pow_one(%rip), %xmm2    # 累乘器
.Lpow_loop:
    testq   %rax, %rax
    jz      .Lpow_done
    testb   $1, %al
    jz      .Lpow_square
    mulsd   %xmm0, %xmm2
.Lpow_square:
    mulsd   %xmm0, %xmm0
    shrq    $1, %rax
    jmp     .Lpow_loop
.Lpow_done:
    movsd   %xmm2, %xmm0
    ret
    .size   myPow, .-myPow

    .section .rodata
    .align  8
pow_one:
    .double 1.0

    .section .note.GNU-stack,"",@progbits