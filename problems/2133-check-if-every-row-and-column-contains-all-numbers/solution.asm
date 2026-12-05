; LeetCode 2133. Check if Every Row and Column Contains All Numbers
; bool checkValid(int **matrix, int matrixSize, int *matrixColSize)
; 分别检查每一行和每一列：值必须落在 1..n，且不能重复。
;
; System V AMD64 ABI: rdi = matrix, esi = matrixSize, rdx = matrixColSize

default rel

section .bss
align 4
valid_counts:
    resd 101

section .text
global checkValid
checkValid:
    lea     r8, [rel valid_counts]
    xor     r9d, r9d                ; 行下标
.row:
    cmp     r9d, esi
    jge     .columns
    mov     ecx, 1                  ; 清空 1..n 的计数
.zero_row:
    cmp     ecx, esi
    jg      .zero_row_done
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero_row
.zero_row_done:
    mov     r11, qword [rdi + r9*8]
    xor     r10d, r10d              ; 列下标
.row_col:
    cmp     r10d, esi
    jge     .next_row
    mov     eax, dword [r11 + r10*4]
    cmp     eax, 1
    jl      .fail
    cmp     eax, esi
    jg      .fail
    cmp     dword [r8 + rax*4], 0
    jne     .fail
    mov     dword [r8 + rax*4], 1
    inc     r10d
    jmp     .row_col
.next_row:
    inc     r9d
    jmp     .row

.columns:
    xor     r9d, r9d                ; 列下标
.col:
    cmp     r9d, esi
    jge     .ok
    mov     ecx, 1
.zero_col:
    cmp     ecx, esi
    jg      .zero_col_done
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero_col
.zero_col_done:
    xor     r10d, r10d              ; 行下标
.col_row:
    cmp     r10d, esi
    jge     .next_col
    mov     r11, qword [rdi + r10*8]
    mov     eax, dword [r11 + r9*4]
    cmp     eax, 1
    jl      .fail
    cmp     eax, esi
    jg      .fail
    cmp     dword [r8 + rax*4], 0
    jne     .fail
    mov     dword [r8 + rax*4], 1
    inc     r10d
    jmp     .col_row
.next_col:
    inc     r9d
    jmp     .col

.ok:
    mov     eax, 1
    ret
.fail:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
