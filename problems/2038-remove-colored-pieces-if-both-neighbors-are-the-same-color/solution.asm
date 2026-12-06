; LeetCode 2038. Remove Colored Pieces if Both Neighbors are the Same Color
; bool winnerOfGame(char *colors)
; 统计 Alice（AAA）和 Bob（BBB）各自还能删掉的棋子数，多者获胜。
;
; System V AMD64 ABI: rdi = colors

default rel

section .text
global winnerOfGame
winnerOfGame:
    xor     r8d, r8d                ; Alice moves
    xor     r9d, r9d                ; Bob moves
    mov     ecx, 1

.loop:
    cmp     byte [rdi + rcx], 0
    je      .done
    cmp     byte [rdi + rcx + 1], 0
    je      .done
    mov     dl, byte [rdi + rcx]
    mov     al, byte [rdi + rcx - 1]
    cmp     al, dl
    jne     .next
    cmp     dl, byte [rdi + rcx + 1]
    jne     .next
    cmp     dl, 'A'
    jne     .bob
    inc     r8d
    jmp     .next
.bob:
    inc     r9d
.next:
    inc     ecx
    jmp     .loop

.done:
    xor     eax, eax
    cmp     r8d, r9d
    setg    al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
