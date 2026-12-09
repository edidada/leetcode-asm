; LeetCode 2022. Convert 1D Array Into 2D Array
; int **construct2DArray(int *original, int originalSize, int m, int n,
;                        int *returnSize, int **returnColumnSizes)
; 若 m*n != originalSize 返回空；否则按行切片，返回行指针数组与列大小数组。
;
; System V AMD64 ABI: rdi = original, esi = size, edx = m, ecx = n,
;                     r8 = returnSize, r9 = returnColumnSizes

default rel

%define MMAX 1000

section .bss
align 8
c2_rows: resq MMAX
c2_cols: resd MMAX

section .text
global construct2DArray
construct2DArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; original
    mov     r13d, esi               ; size
    mov     r14d, edx               ; m
    mov     r15d, ecx               ; n
    mov     rbx, r8                 ; returnSize
    mov     rbp, r9                 ; returnColumnSizes

    mov     eax, r14d
    imul    eax, r15d
    cmp     eax, r13d
    je      .fill
    mov     dword [rbx], 0
    mov     qword [rbp], 0
    xor     eax, eax
    jmp     .out

.fill:
    lea     rdi, [rel c2_cols]
    xor     ecx, ecx
    mov     eax, r15d
.cset:
    cmp     ecx, r14d
    jge     .cend
    mov     [rdi + rcx*4], eax
    inc     ecx
    jmp     .cset
.cend:
    lea     r8, [rel c2_rows]
    xor     ecx, ecx                ; i
.rows:
    cmp     ecx, r14d
    jge     .done
    mov     eax, ecx
    imul    eax, r15d               ; i*n
    movsxd  rdx, eax
    lea     rdx, [r12 + rdx*4]
    mov     [r8 + rcx*8], rdx
    inc     ecx
    jmp     .rows
.done:
    mov     [rbx], r14d
    lea     rax, [rel c2_cols]
    mov     [rbp], rax
    lea     rax, [rel c2_rows]
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits