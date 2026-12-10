; LeetCode 1476. Subrectangle Queries
; SubrectangleQueries* subrectangleQueriesCreate(int **rectangle, int rectangleSize, int *rectangleColSize)
; void subrectangleQueriesUpdateSubrectangle(SubrectangleQueries *obj, int row1, int col1, int row2, int col2, int newValue)
; int  subrectangleQueriesGetValue(SubrectangleQueries *obj, int row, int col)
; void subrectangleQueriesFree(SubrectangleQueries *obj)
;
; 用一块静态缓冲区保存矩阵副本（行优先），更新时直接改范围内的单元，查询时按下标读。
;
; create 的 ABI：rdi = rectangle, esi = rows, rdx = colSize
; update 的 ABI：rdi = obj, esi = row1, edx = col1, ecx = row2, r8d = col2, r9d = newValue
; getValue 的 ABI：rdi = obj, esi = row, edx = col

default rel
%define MAXCELL 40000

section .bss
align 4
sq_dims: resd 2                     ; [0]=rows, [1]=cols
sq_data: resd MAXCELL

section .text
global subrectangleQueriesCreate
global subrectangleQueriesUpdateSubrectangle
global subrectangleQueriesGetValue
global subrectangleQueriesFree

subrectangleQueriesCreate:
    push    rbp
    push    rbx
    mov     rbx, rdi                ; 原矩阵
    lea     rbp, [rel sq_data]
    lea     r10, [rel sq_dims]
    mov     [r10], esi              ; rows
    mov     eax, [rdx]
    mov     [r10 + 4], eax          ; cols
    mov     r8d, esi                ; rows
    mov     r9d, eax                ; cols
    xor     r11d, r11d              ; i
.row:
    cmp     r11d, r8d
    jge     .ret
    movsxd  rcx, r11d
    mov     rdx, [rbx + rcx*8]      ; 第 i 行
    xor     ecx, ecx                ; j
.col:
    cmp     ecx, r9d
    jge     .next
    mov     eax, r11d
    imul    eax, r9d
    add     eax, ecx
    mov     esi, [rdx + rcx*4]
    mov     [rbp + rax*4], esi
    inc     ecx
    jmp     .col
.next:
    inc     r11d
    jmp     .row
.ret:
    lea     rax, [rel sq_dims]
    pop     rbx
    pop     rbp
    ret

subrectangleQueriesUpdateSubrectangle:
    push    rbp
    lea     rbp, [rel sq_data]
    lea     r10, [rel sq_dims]
    mov     r10d, [r10 + 4]         ; cols
    mov     r11d, esi               ; i = row1
.urow:
    cmp     r11d, ecx               ; row2
    jg      .uend
    mov     eax, r11d
    imul    eax, r10d
    add     eax, edx                ; i*cols + col1
    mov     esi, edx                ; j = col1
.ucol:
    cmp     esi, r8d                ; col2
    jg      .unext
    mov     [rbp + rax*4], r9d      ; newValue
    inc     eax
    inc     esi
    jmp     .ucol
.unext:
    inc     r11d
    jmp     .urow
.uend:
    pop     rbp
    ret

subrectangleQueriesGetValue:
    lea     r10, [rel sq_dims]
    mov     ecx, [r10 + 4]          ; cols
    mov     eax, esi
    imul    eax, ecx
    add     eax, edx
    lea     r10, [rel sq_data]
    mov     eax, [r10 + rax*4]
    ret

subrectangleQueriesFree:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits