; LeetCode 877. Stone Game
; bool stoneGame(int* piles, int pilesSize)
;
; 石子总数为偶数、总数固定，先手必赢：先手总能拿到下标之和为奇/偶的所有堆中较大的一组。

section .text
global stoneGame
stoneGame:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits