# LeetCode 441. Arranging Coins
# int arrangeCoins(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 二分查找最大的 k 使 k*(k+1)/2 <= n，乘积用 64 位避免溢出。

    .text
    .globl  arrangeCoins
    .type   arrangeCoins, @function
arrangeCoins:
    movslq  %edi, %rax
    testq   %rax, %rax
    jle     .Lac_zero
    movq    $1, %rcx
    movq    %rax, %rdx
.Lac_loop:
    cmpq    %rdx, %rcx
    jg      .Lac_done
    leaq    (%rcx,%rdx), %r8
    shrq    $1, %r8
    leaq    1(%r8), %r9
    imulq   %r8, %r9
    shrq    $1, %r9
    cmpq    %rax, %r9
    jle     .Lac_lo
    leaq    -1(%r8), %rdx
    jmp     .Lac_loop
.Lac_lo:
    leaq    1(%r8), %rcx
    jmp     .Lac_loop
.Lac_done:
    movl    %edx, %eax
    ret
.Lac_zero:
    xorl    %eax, %eax
    ret
    .size   arrangeCoins, .-arrangeCoins

    .section .note.GNU-stack,"",@progbits
