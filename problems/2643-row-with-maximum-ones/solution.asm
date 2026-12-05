; LeetCode 2643. Row With Maximum Ones
; int *rowAndMaximumOnes(int **mat, int matSize, int *matColSize, int *returnSize)
; 逐行统计 1 的个数，记录数量最多的行；数量相同时取行号最小者。
;
; System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize,
;                     rcx = returnSize, 返回值 rax 指向静态数组 [row, count]

default rel

section .bss
align 4
rmo_result:
    resd 2

section .text
global rowAndMaximumOnes
rowAndMaximumOnes:
    mov     dword [rcx], 2
    mov     r8d, dword [rdx]        ; 列数
    xor     r9d, r9d                ; 最佳行号
    xor     r10d, r10d              ; 最佳 1 的个数
    xor     r11d, r11d              ; 行下标

.row_loop:
    cmp     r11d, esi
    jge     .done
    mov     rax, qword [rdi + r11*8]
    xor     edx, edx                ; 本行 1 的个数
    xor     ecx, ecx                ; 列下标
.col_loop:
    cmp     ecx, r8d
    jge     .row_done
    cmp     dword [rax + rcx*4], 0
    je      .skip
    inc     edx
.skip:
    inc     ecx
    jmp     .col_loop

.row_done:
    cmp     edx, r10d
    jle     .next_row
    mov     r10d, edx
    mov     r9d, r11d
.next_row:
    inc     r11d
    jmp     .row_loop

.done:
    lea     rax, [rel rmo_result]
    mov     dword [rax], r9d
    mov     dword [rax + 4], r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
