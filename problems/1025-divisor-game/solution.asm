; LeetCode 1025. Divisor Game
; bool divisorGame(int n)
; 偶数必胜、奇数必败：偶数总能减去 1 交给对手一个奇数，奇数只能交给对手偶数。
;
; System V AMD64 ABI

default rel

section .text
global divisorGame
divisorGame:
    test    edi, 1
    sete    al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
