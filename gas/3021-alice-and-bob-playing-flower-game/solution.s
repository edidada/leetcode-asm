# LeetCode 3021. Alice and Bob Playing Flower Game
# long long flowerGame(int n, int m)
# 当且仅当 x 与 y 一奇一偶时 Alice 获胜，统计奇数/偶数个数后相乘。
#
# System V AMD64 ABI: edi = n, esi = m, 返回值 rax

    .text
    .globl  flowerGame
    .type   flowerGame, @function
flowerGame:
    movl    %edi, %eax
    incl    %eax
    shrl    $1, %eax                # n 中奇数个数
    movl    %edi, %r8d
    shrl    $1, %r8d                # n 中偶数个数
    movl    %esi, %ecx
    incl    %ecx
    shrl    $1, %ecx                # m 中奇数个数
    movl    %esi, %r9d
    shrl    $1, %r9d                # m 中偶数个数

    movl    %eax, %r10d
    imulq   %r9, %r10               # 奇数 n * 偶数 m
    movl    %r8d, %r11d
    imulq   %rcx, %r11              # 偶数 n * 奇数 m
    addq    %r11, %r10
    movq    %r10, %rax
    ret
    .size   flowerGame, .-flowerGame

    .section .note.GNU-stack,"",@progbits