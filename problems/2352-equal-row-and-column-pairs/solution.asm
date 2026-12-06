; LeetCode 2352. Equal Row and Column Pairs
; int equalPairs(int **grid, int gridSize, int *gridColSize)
; 枚举每个 (行, 列) 组合，逐元素比较 grid[r][k] 与 grid[k][c]。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, 返回值 eax

default rel

section .text
global equalPairs
equalPairs:
    xor     r8d, r8d                ; 答案
    xor     r9d, r9d                ; 行 r
.row:
    cmp     r9d, esi
    jge     .done
    mov     r10, [rdi + r9*8]       ; 第 r 行
    xor     r11d, r11d              ; 列 c
.col:
    cmp     r11d, esi
    jge     .next_row
    xor     ecx, ecx                ; 元素下标 k
.elem:
    cmp     ecx, esi
    jge     .match
    mov     eax, dword [r10 + rcx*4]   ; grid[r][k]
    mov     rdx, [rdi + rcx*8]         ; 第 k 行
    cmp     eax, dword [rdx + r11*4]   ; grid[k][c]
    jne     .next_col
    inc     ecx
    jmp     .elem
.match:
    inc     r8d
.next_col:
    inc     r11d
    jmp     .col
.next_row:
    inc     r9d
    jmp     .row
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
