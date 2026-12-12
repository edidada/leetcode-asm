# LeetCode 877. Stone Game
# int stoneGame(int *piles, int pilesSize)
#
# 石子总数为偶数、总数固定，先手必赢：先手总能拿到下标之和为奇/偶的所有堆中较大的一组。
#
# System V AMD64 ABI: rdi = piles, esi = pilesSize, 返回值 eax

    .text
    .globl  stoneGame
    .type   stoneGame, @function
stoneGame:
    movl    $1, %eax
    ret
    .size   stoneGame, .-stoneGame

    .section .note.GNU-stack,"",@progbits