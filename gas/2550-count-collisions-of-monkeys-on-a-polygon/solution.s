# LeetCode 2550. Count Collisions of Monkeys on a Polygon
# int monkeyMove(int n)
# 每只猴子有顺时针、逆时针两种走法，共 2^n 种。只有全部同向的 2 种情况
# 不会发生碰撞，所以答案为 2^n - 2 (mod 1e9+7)。用快速幂计算。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  monkeyMove
    .type   monkeyMove, @function
monkeyMove:
    movl    %edi, %ecx              # n
    movq    $1, %r11                # 结果
    movl    $2, %r8d                # 底数
    movl    $1000000007, %r9d
.Lmm_loop:
    testl   %ecx, %ecx
    jz      .Lmm_done
    testl   $1, %ecx
    jz      .Lmm_square
    movq    %r11, %rax
    imulq   %r8, %rax
    xorl    %edx, %edx
    divq    %r9
    movq    %rdx, %r11
.Lmm_square:
    movq    %r8, %rax
    imulq   %rax, %rax
    xorl    %edx, %edx
    divq    %r9
    movq    %rdx, %r8
    shrl    $1, %ecx
    jmp     .Lmm_loop
.Lmm_done:
    movq    %r11, %rax
    subq    $2, %rax
    jns     .Lmm_ret
    addq    $1000000007, %rax       # 处理结果为负的情况
.Lmm_ret:
    ret
    .size   monkeyMove, .-monkeyMove

    .section .note.GNU-stack,"",@progbits