; LeetCode 1351. Count Negative Numbers in a Sorted Matrix
; int countNegatives(int **grid, int gridSize, int *gridColSize)
; 逐行逐列扫描整个矩阵，统计负数个数。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .text
global countNegatives
countNegatives:
    xor     eax, eax                ; count = 0
    xor     ecx, ecx                ; row index

.outer:
    cmp     ecx, esi
    jge     .done
    mov     r8, qword [rdi + rcx*8] ; row pointer
    mov     r9d, dword [rdx + rcx*4] ; column count
    xor     r10d, r10d              ; column index

.inner:
    cmp     r10d, r9d
    jge     .next_row
    cmp     dword [r8 + r10*4], 0
    jge     .skip
    inc     eax
.skip:
    inc     r10d
    jmp     .inner

.next_row:
    inc     ecx
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
