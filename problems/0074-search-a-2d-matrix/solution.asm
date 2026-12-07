; LeetCode 74. Search a 2D Matrix
; int searchMatrix(int **matrix, int m, int n, int target)
; 展平后二分查找。
;
; System V AMD64 ABI: rdi = matrix, esi = m, edx = n, ecx = target

default rel

section .text
global searchMatrix
searchMatrix:
    mov     r8d, esi
    imul    r8d, edx
    mov     esi, edx
    xor     r9d, r9d
    mov     r10d, r8d
    dec     r10d
.loop:
    cmp     r9d, r10d
    jg      .no
    mov     eax, r9d
    add     eax, r10d
    shr     eax, 1
    mov     r11d, eax
    xor     edx, edx
    div     esi
    mov     r8, qword [rdi + rax * 8]
    mov     eax, edx
    mov     r8d, dword [r8 + rax * 4]
    cmp     r8d, ecx
    je      .found
    jl      .right
    mov     r10d, r11d
    dec     r10d
    jmp     .loop
.right:
    mov     r9d, r11d
    inc     r9d
    jmp     .loop
.found:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
