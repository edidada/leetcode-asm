; LeetCode 3033. Modify the Matrix
; int **modifiedMatrix(int **matrix, int matrixSize, int *matrixColSize,
;                      int *returnSize, int **returnColumnSizes)
; 复制矩阵，把每个 -1 替换成所在列的最大值。
;
; 栈局部：i [rsp]，returnColumnSizes 备份 [rsp+8]
; 寄存器：r12 matrix, r13d M, r14d N, r15 res, rbx colsizes, rbp returnSize

default rel

extern malloc

section .text
global modifiedMatrix
modifiedMatrix:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, [rdx]
    mov     rbp, rcx
    mov     [rsp+8], r8

    mov     edi, r13d
    shl     edi, 3
    call    malloc wrt ..plt
    mov     r15, rax
    mov     edi, r13d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     rbx, rax
    mov     rcx, [rsp+8]
    mov     [rcx], rbx

    mov     dword [rsp], 0
.copyloop:
    mov     eax, [rsp]
    cmp     eax, r13d
    jge     .copydone
    mov     edi, r14d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     ecx, [rsp]
    mov     [r15+rcx*8], rax
    mov     [rbx+rcx*4], r14d
    mov     r8, [r12+rcx*8]
    xor     r9d, r9d
.crow:
    cmp     r9d, r14d
    jge     .cnext
    mov     edx, [r8+r9*4]
    mov     [rax+r9*4], edx
    inc     r9d
    jmp     .crow
.cnext:
    inc     dword [rsp]
    jmp     .copyloop
.copydone:
    xor     ecx, ecx                ; j
.colloop:
    cmp     ecx, r14d
    jge     .finish
    mov     eax, -0x80000000        ; 列最大值
    xor     r9d, r9d
.cmax:
    cmp     r9d, r13d
    jge     .cmaxdone
    mov     r8, [r12+r9*8]
    mov     edx, [r8+rcx*4]
    cmp     edx, eax
    jle     .cmaxnext
    mov     eax, edx
.cmaxnext:
    inc     r9d
    jmp     .cmax
.cmaxdone:
    xor     r9d, r9d
.cfill:
    cmp     r9d, r13d
    jge     .cnext2
    mov     r8, [r15+r9*8]
    cmp     dword [r8+rcx*4], -1
    jne     .cfnext
    mov     [r8+rcx*4], eax
.cfnext:
    inc     r9d
    jmp     .cfill
.cnext2:
    inc     ecx
    jmp     .colloop

.finish:
    mov     eax, r13d
    mov     [rbp], eax
    mov     rax, r15
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits