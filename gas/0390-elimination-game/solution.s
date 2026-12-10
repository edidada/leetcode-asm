# LeetCode 390. Elimination Game
# int eliminationGame(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 递推 f(n) = 2 * (1 + n/2 - f(n/2))

    .text
    .globl  eliminationGame
    .type   eliminationGame, @function
eliminationGame:
    pushq   %rbx
    cmpl    $1, %edi
    jle     .Leg_one
    movl    %edi, %ebx
    shrl    $1, %ebx                # m = n / 2
    movl    %ebx, %edi
    call    eliminationGame         # eax = f(m)
    leal    1(%rbx), %ecx
    subl    %eax, %ecx
    shll    $1, %ecx
    movl    %ecx, %eax
    popq    %rbx
    ret
.Leg_one:
    movl    $1, %eax
    popq    %rbx
    ret
    .size   eliminationGame, .-eliminationGame

    .section .note.GNU-stack,"",@progbits