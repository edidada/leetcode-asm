; LeetCode 1252. Cells with Odd Values in a Matrix
; int oddCells(int m, int n, int **indices, int indicesSize, int *indicesColSize)
; 用一个 m*n 的字节矩阵模拟所有行、列加一操作，最后统计奇数值格子。
;
; System V AMD64 ABI: edi = m, esi = n, rdx = indices,
;                     ecx = indicesSize, r8 = indicesColSize

default rel

section .bss
odd_cells_matrix:
    resb 2500

section .text
global oddCells
oddCells:
    lea     r9, [rel odd_cells_matrix]

    ; 清空 m*n 个格子
    mov     eax, edi
    imul    eax, esi
    xor     r10d, r10d
.clear:
    cmp     r10d, eax
    jge     .apply_init
    mov     byte [r9 + r10], 0
    inc     r10d
    jmp     .clear

.apply_init:
    xor     r10d, r10d              ; 操作下标
.apply:
    cmp     r10d, ecx
    jge     .count_init
    mov     rax, qword [rdx + r10*8]
    mov     r11d, dword [rax]       ; row
    mov     r8d, dword [rax + 4]    ; col

    ; 整行加一
    mov     eax, r11d
    imul    eax, esi                ; row * n
    lea     r11, [r9 + rax]
    xor     eax, eax
.row:
    cmp     eax, esi
    jge     .col_init
    inc     byte [r11 + rax]
    inc     eax
    jmp     .row

    ; 整列加一
.col_init:
    xor     eax, eax
.col:
    cmp     eax, edi
    jge     .next
    mov     r11d, eax
    imul    r11d, esi
    add     r11d, r8d
    inc     byte [r9 + r11]
    inc     eax
    jmp     .col

.next:
    inc     r10d
    jmp     .apply

.count_init:
    mov     r10d, edi
    imul    r10d, esi               ; 总格子数
    xor     r11d, r11d
    xor     eax, eax
.count:
    cmp     r11d, r10d
    jge     .done
    movzx   r8d, byte [r9 + r11]
    test    r8d, 1
    jz      .count_next
    inc     eax
.count_next:
    inc     r11d
    jmp     .count

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
