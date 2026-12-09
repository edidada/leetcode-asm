; LeetCode 4052. Cyclically Shift Rows and Columns
; int **cyclicShift(int n, int **grid, int gridSize, int *gridColSize, int *rowShift, int rowShiftSize,
;                   int *colShift, int colShiftSize, int *returnSize, int **returnColumnSizes)
; 第一步按 rowShift 把第 i 行整体左移，第二步按 colShift 把第 j 列整体上移。
;
; System V AMD64 ABI: edi = n, rsi = grid, edx = gridSize, rcx = gridColSize,
;                     r8 = rowShift, r9d = rowShiftSize, [rsp+8] = colShift,
;                     [rsp+16] = colShiftSize, [rsp+24] = returnSize, [rsp+32] = returnColumnSizes

default rel

%define NMAX 200

section .bss
align 16
cs_tmp:  resd NMAX*NMAX
cs_out:  resd NMAX*NMAX
cs_rows: resq NMAX
cs_cols: resd NMAX

section .text
global cyclicShift
cyclicShift:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; n
    mov     r13, rsi                ; grid
    mov     r14, r8                 ; rowShift
    mov     r15, [rsp + 56]         ; colShift（6 次 push 后偏移 48 + 8）
    mov     rbx, [rsp + 72]         ; returnSize
    mov     rbp, [rsp + 80]         ; returnColumnSizes

    ; ---- 第一步：行左移 ----
    xor     ecx, ecx                ; i
.rowloop:
    cmp     ecx, r12d
    jge     .colloopinit
    movsxd  rax, ecx
    mov     rsi, [r13 + rax*8]      ; grid[i]
    mov     r9d, [r14 + rax*4]      ; rowShift[i]
    ; k = rowShift[i] % n
    mov     eax, r9d
    xor     edx, edx
    div     r12d
    mov     r9d, edx                ; k
    movsxd  rax, ecx
    imul    rax, rax, NMAX
    lea     r8, [rel cs_tmp]
    lea     r8, [r8 + rax*4]        ; tmp[i]
    xor     edx, edx                ; j
.rowcol:
    cmp     edx, r12d
    jge     .nextrow
    mov     eax, edx
    sub     eax, r9d
    jge     .nonneg
    add     eax, r12d
.nonneg:
    movsxd  rax, eax
    movsxd  r10, edx
    mov     r11d, [rsi + r10*4]
    mov     [r8 + rax*4], r11d
    inc     edx
    jmp     .rowcol
.nextrow:
    inc     ecx
    jmp     .rowloop

    ; ---- 第二步：列上移 ----
.colloopinit:
    xor     ecx, ecx                ; j
.colloop:
    cmp     ecx, r12d
    jge     .fill
    movsxd  rax, ecx
    mov     r9d, [r15 + rax*4]      ; colShift[j]（== [rsp+56]）
    mov     eax, r9d
    xor     edx, edx
    div     r12d
    mov     r9d, edx                ; k
    xor     edx, edx                ; i
.colrow:
    cmp     edx, r12d
    jge     .nextcol
    ; out[(i - k + n) % n][j] = tmp[i][j]
    mov     eax, edx
    sub     eax, r9d
    jge     .rnonneg
    add     eax, r12d
.rnonneg:
    movsxd  rax, eax                ; 目标行
    imul    rax, rax, NMAX
    movsxd  r10, edx
    imul    r10, r10, NMAX
    add     r10, rcx
    lea     r8, [rel cs_tmp]
    mov     r11d, [r8 + r10*4]
    movsxd  r10, ecx
    add     r10, rax
    lea     r8, [rel cs_out]
    mov     [r8 + r10*4], r11d
    inc     edx
    jmp     .colrow
.nextcol:
    inc     ecx
    jmp     .colloop

.fill:
    mov     [rbx], r12d
    lea     r8, [rel cs_rows]
    lea     r9, [rel cs_cols]
    lea     r10, [rel cs_out]
    xor     ecx, ecx
.fillloop:
    cmp     ecx, r12d
    jge     .ret
    movsxd  rax, ecx
    imul    rax, rax, NMAX
    shl     rax, 2
    lea     rdx, [r10 + rax]
    mov     [r8 + rcx*8], rdx
    mov     [r9 + rcx*4], r12d
    inc     ecx
    jmp     .fillloop
.ret:
    mov     [rbp], r9
    mov     rax, r8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits