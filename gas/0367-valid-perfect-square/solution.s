# LeetCode 367. Valid Perfect Square
# bool isPerfectSquare(int num)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = num, 返回值 al
# 二分查找平方根，平方用 64 位避免溢出

    .text
    .globl  isPerfectSquare
    .type   isPerfectSquare, @function
isPerfectSquare:
    xorl    %r8d, %r8d              # lo
    movl    %edi, %r9d              # hi
    movl    %edi, %edx              # num（零扩展）
.Lvps_loop:
    cmpq    %r9, %r8
    jg      .Lvps_false
    leaq    (%r8,%r9), %r10
    shrq    $1, %r10                # mid
    movq    %r10, %r11
    imulq   %r10, %r11              # mid*mid
    cmpq    %rdx, %r11
    je      .Lvps_true
    jl      .Lvps_right
    leaq    -1(%r10), %r9
    jmp     .Lvps_loop
.Lvps_right:
    leaq    1(%r10), %r8
    jmp     .Lvps_loop
.Lvps_true:
    movl    $1, %eax
    ret
.Lvps_false:
    xorl    %eax, %eax
    ret
    .size   isPerfectSquare, .-isPerfectSquare

    .section .note.GNU-stack,"",@progbits