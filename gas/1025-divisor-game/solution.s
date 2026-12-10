# LeetCode 1025. Divisor Game
# bool divisorGame(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 al
# 偶数必胜、奇数必败

    .text
    .globl  divisorGame
    .type   divisorGame, @function
divisorGame:
    testl   $1, %edi
    sete    %al
    movzbl  %al, %eax
    ret
    .size   divisorGame, .-divisorGame

    .section .note.GNU-stack,"",@progbits