; LeetCode 4061. Minimum Queen Moves to Reach Target
; int minQueenMoves(int *source, int *target, int targetSize)
; 皇后一步可到同行/同列/同对角线；否则两步一定可达（8x8 棋盘）。
;
; System V AMD64 ABI: rdi = source, rsi = target, edx = targetSize

default rel

section .text
global minQueenMoves
minQueenMoves:
    mov     r8d, [rdi]              ; sr
    mov     r9d, [rdi + 4]          ; sc
    mov     r10d, [rsi]             ; tr
    mov     r11d, [rsi + 4]         ; tc
    cmp     r8d, r10d
    jne     .notsame
    cmp     r9d, r11d
    jne     .notsame
    xor     eax, eax
    ret
.notsame:
    cmp     r8d, r10d
    je      .one
    cmp     r9d, r11d
    je      .one
    mov     eax, r8d
    sub     eax, r10d
    mov     ecx, eax
    neg     ecx
    cmp     eax, 0
    jge     .drow
    mov     eax, ecx
.drow:
    mov     edx, r9d
    sub     edx, r11d
    mov     ecx, edx
    neg     ecx
    cmp     edx, 0
    jge     .dcol
    mov     edx, ecx
.dcol:
    cmp     eax, edx
    je      .one
    mov     eax, 2
    ret
.one:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits