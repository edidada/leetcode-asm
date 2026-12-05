; LeetCode 836. Rectangle Overlap
; bool isRectangleOverlap(int *rec1, int rec1Size, int *rec2, int rec2Size)
; 两个矩形重叠当且仅当 x 方向和 y 方向的区间都相交。
;
; 矩形格式：[x1, y1, x2, y2]
; System V AMD64 ABI: rdi = rec1, rsi = rec1Size, rdx = rec2, rcx = rec2Size

default rel

section .text
global isRectangleOverlap
isRectangleOverlap:
    mov     eax, dword [rdx]        ; rec2.x1
    cmp     eax, dword [rdi + 8]    ; rec1.x2
    jge     .false

    mov     eax, dword [rdi]        ; rec1.x1
    cmp     eax, dword [rdx + 8]    ; rec2.x2
    jge     .false

    mov     eax, dword [rdx + 4]    ; rec2.y1
    cmp     eax, dword [rdi + 12]   ; rec1.y2
    jge     .false

    mov     eax, dword [rdi + 4]    ; rec1.y1
    cmp     eax, dword [rdx + 12]   ; rec2.y2
    jge     .false

    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
