; LeetCode 2128. Remove All Ones With Row and Column Flips
; bool removeOnes(int **grid, int gridSize, int *gridColSize)
; 每一行要么与第一行完全相同，要么与第一行逐位相反。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .text
global removeOnes
removeOnes:
    cmp     esi, 1
    jle     .true                   ; 0 或 1 行无需翻转
    mov     ecx, dword [rdx]        ; n = 列数
    mov     r8, qword [rdi]         ; row0
    mov     r9d, 1                  ; i = 1

.row_loop:
    cmp     r9d, esi
    jge     .true
    mov     r10, qword [rdi + r9*8] ; row i
    mov     eax, dword [r8]
    xor     eax, dword [r10]        ; 两行首元素是否不同
    xor     r11d, r11d              ; j = 0

.col_loop:
    cmp     r11d, ecx
    jge     .next_row
    mov     edx, dword [r8 + r11*4]
    xor     edx, dword [r10 + r11*4]
    cmp     edx, eax
    jne     .false
    inc     r11d
    jmp     .col_loop

.next_row:
    inc     r9d
    jmp     .row_loop

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
