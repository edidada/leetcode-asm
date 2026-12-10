# LeetCode 1837. Sum of Digits in Base K
# int sumBase(int n, int k)
# 不断用 n 除以 k，把每次的余数累加，直到 n 变成 0。
#
# System V AMD64 ABI: edi = n, esi = k, 返回值 eax

    .text
    .globl  sumBase
    .type   sumBase, @function
sumBase:
    xorl    %r8d, %r8d              # 数位和

.Lsb_loop:
    testl   %edi, %edi
    jz      .Lsb_done
    movl    %edi, %eax
    xorl    %edx, %edx
    divl    %esi                    # eax = 商, edx = 余数
    addl    %edx, %r8d
    movl    %eax, %edi
    jmp     .Lsb_loop

.Lsb_done:
    movl    %r8d, %eax
    ret
    .size   sumBase, .-sumBase

    .section .note.GNU-stack,"",@progbits