; LeetCode 240. Search a 2D Matrix II
; int searchMatrix2(int **matrix, int rows, int cols, int target)
; 右上角起点阶梯搜索。
;
; System V AMD64 ABI: rdi = matrix, esi = rows, edx = cols, ecx = target

default rel

section .text
global searchMatrix2
searchMatrix2:
    xor     r8d, r8d
    mov     r9d, edx
    dec     r9d
.loop:
    cmp     r8d, esi
    jge     .no
    cmp     r9d, 0
    jl      .no
    mov     rax, qword [rdi + r8 * 8]
    mov     r10d, dword [rax + r9 * 4]
    cmp     r10d, ecx
    je      .yes
    jl      .down
    dec     r9d
    jmp     .loop
.down:
    inc     r8d
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
