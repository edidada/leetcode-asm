; LeetCode 390. Elimination Game
; int eliminationGame(int n)
; 递推 f(n) = 2*(1 + n/2 - f(n/2))。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global eliminationGame
eliminationGame:
    push    rbx
    cmp     edi, 1
    jle     .one
    mov     ebx, edi
    shr     ebx, 1              ; m = n/2
    mov     edi, ebx
    call    eliminationGame     ; eax = f(m)
    lea     ecx, [rbx + 1]
    sub     ecx, eax
    shl     ecx, 1
    mov     eax, ecx
    pop     rbx
    ret
.one:
    mov     eax, 1
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
