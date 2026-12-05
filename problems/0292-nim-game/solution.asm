; LeetCode 292. Nim Game
; bool canWinNim(int n)
; 只要 n 不是 4 的倍数，先手必胜。
;
; System V AMD64 ABI: edi = n, 返回值 al

default rel

section .text
global canWinNim
canWinNim:
    mov     eax, edi
    and     eax, 3
    setne   al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
