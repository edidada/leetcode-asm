# LeetCode 1688. Count of Matches in Tournament
# int numberOfMatches(int n)
# 每场比赛淘汰一支队伍，n 支队伍决出冠军共需 n - 1 场。
#
# System V AMD64 ABI: edi = n

    .text
    .globl  numberOfMatches
    .type   numberOfMatches, @function
numberOfMatches:
    leal    -1(%rdi), %eax
    ret
    .size   numberOfMatches, .-numberOfMatches

    .section .note.GNU-stack,"",@progbits