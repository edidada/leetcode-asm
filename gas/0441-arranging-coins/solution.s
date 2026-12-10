# LeetCode 441. Arranging Coins
# int arrangeCoins(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 二分最大的 k 使 k*(k+1)/2 <= n，乘法用 64 位

    .text
    .globl  arrangeCoins
    .type   arrangeCoins, @function
arrangeCoins:
    xorl    %r8d, %r8d              # lo
    movl    %edi, %r9d              # hi
    movl    %edi, %edx              # n（零扩展）
    xorl    %eax, %eax
.Lac_loop:
    cmpq    %r9, %r8
    jg      .Lac_done
    leaq    (%r8,%r9), %r10
    shrq    $1, %r10                # mid
    leaq    1(%r10), %r11
    imulq   %r10, %r11
    shrq    $1, %r11                # mid*(mid+1)/2
    cmpq    %rdx, %r11
    jg      .Lac_too_big
    movq    %r10, %rax
    leaq    1(%r10), %r8
    jmp     .Lac_loop
.Lac_too_big:
    leaq    -1(%r10), %r9
    jmp     .Lac_loop
.Lac_done:
    ret
    .size   arrangeCoins, .-arrangeCoins

    .section .note.GNU-stack,"",@progbits