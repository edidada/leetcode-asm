; LeetCode 275. H-Index II
; int hIndex(int *citations, int citationsSize)
; 二分第一个满足 citations[mid] >= n - mid 的位置，答案即 n - lo。
;
; System V AMD64 ABI: rdi = citations, esi = n

default rel

section .text
global hIndex
hIndex:
    xor     eax, eax            ; lo = 0
    mov     r8d, esi            ; hi = n
.loop:
    cmp     eax, r8d
    jge     .done
    mov     r9d, eax
    add     r9d, r8d
    shr     r9d, 1              ; mid
    mov     r10d, esi
    sub     r10d, r9d           ; n - mid
    mov     r11d, dword [rdi + r9*4]
    cmp     r11d, r10d
    jge     .left
    mov     eax, r9d
    inc     eax
    jmp     .loop
.left:
    mov     r8d, r9d
    jmp     .loop
.done:
    mov     eax, esi
    sub     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits