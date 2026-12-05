; LeetCode 2923. Find Champion I
; int findChampion(int **grid, int gridSize, int *gridColSize)
; 冠军所在行除对角线外应全为 1，即该行 1 的个数等于 gridSize - 1。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .text
global findChampion
findChampion:
    xor     eax, eax                ; row
.row_loop:
    cmp     eax, esi
    jge     .done                   ; 题目保证存在冠军
    mov     r8, [rdi + rax*8]       ; grid[row]
    xor     ecx, ecx                ; col
    xor     edx, edx                ; ones
.col_loop:
    cmp     ecx, esi
    jge     .row_checked
    cmp     dword [r8 + rcx*4], 1
    jne     .col_next
    inc     edx
.col_next:
    inc     ecx
    jmp     .col_loop
.row_checked:
    lea     r9d, [rsi - 1]
    cmp     edx, r9d
    je      .done
    inc     eax
    jmp     .row_loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
