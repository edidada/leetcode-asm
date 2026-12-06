; LeetCode 1380. Lucky Numbers in a Matrix
; int *luckyNumbers(int **matrix, int matrixSize, int *matrixColSize, int *returnSize)
; 先求每行最小值与每列最大值，再收集同时等于行最小值和列最大值的元素。
;
; System V AMD64 ABI: rdi = matrix, esi = matrixSize, rdx = matrixColSize,
;                     rcx = returnSize, 返回值 rax = 结果数组

default rel

section .bss
align 4
lucky_row_min:
    resd 64
lucky_col_max:
    resd 64
lucky_result:
    resd 64

section .text
global luckyNumbers
luckyNumbers:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     rbx, rcx                ; returnSize
    lea     r8, [rel lucky_row_min]
    lea     r9, [rel lucky_col_max]
    lea     r10, [rel lucky_result]
    xor     r11d, r11d              ; 结果数量
    test    esi, esi
    jle     .finish

    mov     r14d, dword [rdx]       ; 列数

    xor     ecx, ecx
.init_rows:
    cmp     ecx, esi
    jge     .init_cols
    mov     dword [r8 + rcx*4], 0x7fffffff
    inc     ecx
    jmp     .init_rows
.init_cols:
    xor     ecx, ecx
.init_cols_loop:
    cmp     ecx, r14d
    jge     .scan_rows
    mov     dword [r9 + rcx*4], -1
    inc     ecx
    jmp     .init_cols_loop

.scan_rows:
    xor     ecx, ecx
.scan_row_loop:
    cmp     ecx, esi
    jge     .collect
    mov     r12, qword [rdi + rcx*8]
    mov     r13d, dword [rdx + rcx*4]
    xor     eax, eax
.scan_col_loop:
    cmp     eax, r13d
    jge     .scan_next_row
    mov     r14d, dword [r12 + rax*4]
    cmp     r14d, dword [r8 + rcx*4]
    jge     .skip_row_min
    mov     dword [r8 + rcx*4], r14d
.skip_row_min:
    cmp     r14d, dword [r9 + rax*4]
    jle     .skip_col_max
    mov     dword [r9 + rax*4], r14d
.skip_col_max:
    inc     eax
    jmp     .scan_col_loop
.scan_next_row:
    inc     ecx
    jmp     .scan_row_loop

.collect:
    xor     r11d, r11d
    xor     ecx, ecx
.col_row:
    cmp     ecx, esi
    jge     .finish
    mov     r12, qword [rdi + rcx*8]
    mov     r13d, dword [rdx + rcx*4]
    xor     eax, eax
.col_col:
    cmp     eax, r13d
    jge     .col_next
    mov     r14d, dword [r12 + rax*4]
    cmp     r14d, dword [r8 + rcx*4]
    jne     .col_skip
    cmp     r14d, dword [r9 + rax*4]
    jne     .col_skip
    mov     dword [r10 + r11*4], r14d
    inc     r11d
.col_skip:
    inc     eax
    jmp     .col_col
.col_next:
    inc     ecx
    jmp     .col_row

.finish:
    mov     dword [rbx], r11d
    mov     rax, r10
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
