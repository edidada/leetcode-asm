; LeetCode 3248. Snake in Matrix
; int finalPositionOfSnake(int n, char **commands, int commandsSize)
; 从 (0,0) 出发模拟移动，最后返回 row * n + col。
;
; System V AMD64 ABI: edi = n, rsi = commands, edx = commandsSize

default rel

section .text
global finalPositionOfSnake
finalPositionOfSnake:
    xor     ecx, ecx                ; command index
    xor     r8d, r8d                ; row
    xor     r9d, r9d                ; col
.loop:
    cmp     ecx, edx
    jge     .done
    mov     r10, [rsi + rcx*8]
    movzx   eax, byte [r10]
    cmp     al, 'D'
    je      .down
    cmp     al, 'U'
    je      .up
    cmp     al, 'L'
    je      .left
    ; 'R'
    inc     r9d
    jmp     .next
.down:
    inc     r8d
    jmp     .next
.up:
    dec     r8d
    jmp     .next
.left:
    dec     r9d
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r8d
    imul    eax, edi
    add     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
