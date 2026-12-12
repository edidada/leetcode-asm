# LeetCode 3222. Find the Winning Player in Coin Game
# char *winningPlayer(int x, int y)
# 每回合必须拿走 1 枚 75 分硬币和 4 枚 10 分硬币。
# 模拟能进行的回合数，奇数回合意味着 Alice 走完最后一步。
#
# System V AMD64 ABI: edi = x, esi = y, 返回值 rax

    .section .rodata
wp_alice:
    .asciz  "Alice"
wp_bob:
    .asciz  "Bob"

    .text
    .globl  winningPlayer
    .type   winningPlayer, @function
winningPlayer:
    xorl    %eax, %eax              # 回合数
.Lwp_loop:
    cmpl    $1, %edi
    jl      .Lwp_done
    cmpl    $4, %esi
    jl      .Lwp_done
    decl    %edi
    subl    $4, %esi
    incl    %eax
    jmp     .Lwp_loop
.Lwp_done:
    testl   $1, %eax
    jz      .Lwp_bob
    leaq    wp_alice(%rip), %rax
    ret
.Lwp_bob:
    leaq    wp_bob(%rip), %rax
    ret
    .size   winningPlayer, .-winningPlayer

    .section .note.GNU-stack,"",@progbits