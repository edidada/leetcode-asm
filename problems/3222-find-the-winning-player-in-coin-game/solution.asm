; LeetCode 3222. Find the Winning Player in Coin Game
; char *winningPlayer(int x, int y)
; 每回合必须拿走 1 枚 75 分硬币和 4 枚 10 分硬币。
; 模拟能进行的回合数，奇数回合意味着 Alice 走完最后一步。

default rel

section .rodata
wp_alice:
    db "Alice", 0
wp_bob:
    db "Bob", 0

section .text
global winningPlayer
winningPlayer:
    xor     eax, eax                ; 回合数
.loop:
    cmp     edi, 1
    jl      .done
    cmp     esi, 4
    jl      .done
    dec     edi
    sub     esi, 4
    inc     eax
    jmp     .loop
.done:
    test    eax, 1
    jz      .bob
    lea     rax, [rel wp_alice]
    ret
.bob:
    lea     rax, [rel wp_bob]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
