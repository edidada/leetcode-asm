# LeetCode 343. Integer Break
# int integerBreak(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 贪心：尽量拆成 3，余 1 时把一个 3 换成 2+2，余 2 时补一个 2

    .text
    .globl  integerBreak
    .type   integerBreak, @function
integerBreak:
    cmpl    $2, %edi
    jne     .Lib_c3
    movl    $1, %eax
    ret
.Lib_c3:
    cmpl    $3, %edi
    jne     .Lib_gen
    movl    $2, %eax
    ret
.Lib_gen:
    movl    %edi, %eax
    xorl    %edx, %edx
    movl    $3, %ecx
    divl    %ecx                    # eax = n/3, edx = n%3
    movl    %edx, %r8d
    movl    %eax, %ecx
    cmpl    $1, %r8d
    jne     .Lib_pow_setup
    decl    %ecx                    # 余 1：少乘一个 3
.Lib_pow_setup:
    movl    $1, %eax
.Lib_pow:
    cmpl    $0, %ecx
    jle     .Lib_scale
    imull   $3, %eax, %eax
    decl    %ecx
    jmp     .Lib_pow
.Lib_scale:
    cmpl    $0, %r8d
    je      .Lib_done
    cmpl    $1, %r8d
    je      .Lib_mul4
    imull   $2, %eax, %eax
    jmp     .Lib_done
.Lib_mul4:
    imull   $4, %eax, %eax
.Lib_done:
    ret
    .size   integerBreak, .-integerBreak

    .section .note.GNU-stack,"",@progbits