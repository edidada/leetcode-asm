; LeetCode 867. Transpose Matrix
; int **transpose(int **matrix, int matrixSize, int *matrixColSize,
;                 int *returnSize, int **returnColumnSizes)
; 转置后行数等于原列数，列数等于原行数，逐元素搬运即可。
;
; System V AMD64 ABI:
;   rdi = matrix, esi = rows, rdx = matrixColSize, rcx = returnSize, r8 = returnColumnSizes

default rel

section .bss
align 8
tm_data:    resd 40000
tm_cols:    resd 200
tm_ptrs:    resq 200

section .text
global transpose
transpose:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; matrix
    mov     r13d, esi               ; rows
    mov     r14d, [rdx]             ; cols
    mov     r15, rcx                ; returnSize
    mov     rbx, r8                 ; returnColumnSizes

    lea     r8, [rel tm_data]
    lea     r9, [rel tm_ptrs]
    lea     r10, [rel tm_cols]

    ; 建立返回行指针：共 r14 行，每行 r13 列
    xor     ecx, ecx
.rowptr:
    cmp     ecx, r14d
    jge     .fill
    movsxd  rax, ecx
    mov     edx, ecx
    imul    edx, r13d
    movsxd  rdx, edx
    lea     r11, [r8 + rdx*4]
    mov     [r9 + rax*8], r11
    mov     [r10 + rax*4], r13d
    inc     ecx
    jmp     .rowptr

.fill:
    xor     ecx, ecx                ; 原行
.outer:
    cmp     ecx, r13d
    jge     .done
    movsxd  rax, ecx
    mov     rsi, [r12 + rax*8]
    xor     edx, edx                ; 原列
.inner:
    cmp     edx, r14d
    jge     .nextrow
    movsxd  rax, edx
    movsxd  r11, edx
    mov     r11d, [rsi + r11*4]
    ; 目标 [col][row]
    mov     eax, edx
    imul    eax, r13d
    add     eax, ecx
    cdqe
    mov     [r8 + rax*4], r11d
    inc     edx
    jmp     .inner
.nextrow:
    inc     ecx
    jmp     .outer

.done:
    mov     [r15], r14d
    mov     [rbx], r10
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits