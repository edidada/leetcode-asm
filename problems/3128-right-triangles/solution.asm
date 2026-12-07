; LeetCode 3128. Right Triangles
; long long numberOfRightTriangles(int **grid, int gridSize, int *gridColSize)
; 先统计每行、每列的 1 的个数。对每个值为 1 的格子，
; 以它为直角顶点可以形成 (rowCount-1)*(colCount-1) 个直角三角形。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .bss
align 4
rt_row:
    resd 1005
rt_col:
    resd 1005

section .text
global numberOfRightTriangles
numberOfRightTriangles:
    push    rbx
    push    rbp
    mov     r8d, dword [rdx]        ; n = 列数
    lea     r9, [rel rt_row]
    lea     r10, [rel rt_col]
    xor     ecx, ecx
.clr_r:
    cmp     ecx, esi
    jge     .clr_c_init
    mov     dword [r9 + rcx*4], 0
    inc     ecx
    jmp     .clr_r
.clr_c_init:
    xor     ecx, ecx
.clr_c:
    cmp     ecx, r8d
    jge     .count_init
    mov     dword [r10 + rcx*4], 0
    inc     ecx
    jmp     .clr_c
.count_init:
    xor     ecx, ecx                ; i = 行
.row:
    cmp     ecx, esi
    jge     .sum_init
    mov     r11, qword [rdi + rcx*8]
    xor     edx, edx                ; j = 列
.col:
    cmp     edx, r8d
    jge     .row_next
    cmp     dword [r11 + rdx*4], 0
    je      .col_next
    inc     dword [r9 + rcx*4]
    inc     dword [r10 + rdx*4]
.col_next:
    inc     edx
    jmp     .col
.row_next:
    inc     ecx
    jmp     .row
.sum_init:
    xor     ebx, ebx                ; 64 位答案
    xor     ecx, ecx
.srow:
    cmp     ecx, esi
    jge     .done
    mov     r11, qword [rdi + rcx*8]
    xor     edx, edx
.scol:
    cmp     edx, r8d
    jge     .srow_next
    cmp     dword [r11 + rdx*4], 0
    je      .scol_next
    mov     ebp, dword [r9 + rcx*4]
    dec     ebp
    mov     eax, dword [r10 + rdx*4]
    dec     eax
    imul    rax, rbp
    add     rbx, rax
.scol_next:
    inc     edx
    jmp     .scol
.srow_next:
    inc     ecx
    jmp     .srow
.done:
    mov     rax, rbx
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
