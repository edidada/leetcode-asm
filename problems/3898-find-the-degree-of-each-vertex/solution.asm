; LeetCode 3898. Find the Degree of Each Vertex
; int *findDegrees(int **matrix, int matrixSize, int *matrixColSize, int *returnSize)
; 无向图邻接矩阵：每个顶点的度就是该行 1 的个数。
;
; System V AMD64 ABI: rdi = matrix, esi = matrixSize, rdx = matrixColSize, rcx = returnSize

default rel

section .bss
align 8
dg_out:     resd 100005

section .text
global findDegrees
findDegrees:
    lea     r8, [rel dg_out]
    xor     r9d, r9d                ; 顶点
.row:
    cmp     r9d, esi
    jge     .done
    movsxd  rax, r9d
    mov     r10, [rdi + rax*8]      ; 该行首地址
    xor     r11d, r11d              ; 度数
    xor     eax, eax
.col:
    cmp     eax, esi
    jge     .store
    cmp     dword [r10 + rax*4], 1
    jne     .skip
    inc     r11d
.skip:
    inc     eax
    jmp     .col
.store:
    movsxd  rax, r9d
    mov     [r8 + rax*4], r11d
    inc     r9d
    jmp     .row
.done:
    mov     dword [rcx], esi
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits