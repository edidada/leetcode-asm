# LeetCode 292. Nim Game
# bool canWinNim(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 al
# n 不是 4 的倍数时先手必胜

    .text
    .globl  canWinNim
    .type   canWinNim, @function
canWinNim:
    movl    %edi, %eax
    andl    $3, %eax
    setne   %al
    movzbl  %al, %eax
    ret
    .size   canWinNim, .-canWinNim

    .section .note.GNU-stack,"",@progbits