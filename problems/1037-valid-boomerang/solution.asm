; LeetCode 1037. Valid Boomerang
; bool isBoomerang(int **points, int pointsSize, int *pointsColSize)
; 三点不共线等价于叉积 (p1 - p0) x (p2 - p0) != 0，同时覆盖了重复点的情况。
;
; System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize

default rel

section .text
global isBoomerang
isBoomerang:
    cmp     esi, 3
    jl      .no
    mov     rax, [rdi]              ; p0
    mov     r8, [rdi + 8]           ; p1
    mov     r9, [rdi + 16]          ; p2
    mov     ecx, [rax]              ; x0
    mov     edx, [rax + 4]          ; y0
    mov     r10d, [r8]              ; x1
    mov     r11d, [r8 + 4]          ; y1
    sub     r10d, ecx               ; dx1
    sub     r11d, edx               ; dy1
    mov     esi, [r9]               ; x2
    mov     edi, [r9 + 4]           ; y2
    sub     esi, ecx                ; dx2
    sub     edi, edx                ; dy2
    mov     eax, r10d
    imul    eax, edi                ; dx1 * dy2
    mov     ecx, r11d
    imul    ecx, esi                ; dy1 * dx2
    cmp     eax, ecx
    je      .no
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits