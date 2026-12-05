; LeetCode 2319. Check if Matrix Is an X-Matrix
; bool checkXMatrix(int **grid, int gridSize, int *gridColSize)
; 主对角线（r == c）和副对角线（r + c == n - 1）上的元素必须非零，
; 其余位置的元素必须为零。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .text
global checkXMatrix
checkXMatrix:
    xor     r9d, r9d                ; 行下标
.row:
    cmp     r9d, esi
    jge     .ok
    mov     r11, qword [rdi + r9*8]
    xor     r10d, r10d              ; 列下标
.col:
    cmp     r10d, esi
    jge     .next_row
    mov     eax, dword [r11 + r10*4]

    cmp     r9d, r10d
    je      .diag
    lea     ecx, [r9 + r10]
    lea     edx, [rsi - 1]
    cmp     ecx, edx
    je      .diag

    test    eax, eax                ; 非对角线必须为 0
    jnz     .fail
    jmp     .next
.diag:
    test    eax, eax                ; 对角线必须非 0
    jz      .fail
.next:
    inc     r10d
    jmp     .col
.next_row:
    inc     r9d
    jmp     .row

.ok:
    mov     eax, 1
    ret
.fail:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
