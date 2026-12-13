; LeetCode 566. Reshape the Matrix
; int **reshapeMatrix(int **nums, int numsSize, int *numsColSize, int r, int c,
;                     int *returnSize, int **returnColumnSizes)
; 元素总数不等则返回空；否则按行优先顺序把元素平铺进一块连续内存。

default rel

extern malloc

section .text

global reshapeMatrix
reshapeMatrix:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     [rsp + 0], rcx            ; r（第 4 个参数）
    mov     [rsp + 8], rdi            ; nums
    mov     [rsp + 24], r8            ; c（第 5 个参数）
    mov     [rsp + 32], r9            ; returnSize
    mov     rax, [rsp + 104]          ; returnColumnSizes（7th arg）
    mov     [rsp + 40], rax
    mov     eax, [rdx]                ; m = numsColSize[0]
    mov     [rsp + 48], rax

    mov     eax, esi
    mov     ecx, [rsp + 48]
    imul    eax, ecx                  ; 元素总数 n*m
    mov     [rsp + 16], rax
    mov     ecx, [rsp + 0]
    mov     edx, [rsp + 24]
    imul    ecx, edx                  ; r*c

    mov     rdi, [rsp + 32]
    mov     dword [rdi], 0
    cmp     eax, ecx
    jne     .null

    mov     ecx, [rsp + 0]
    movsxd  rdi, ecx
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     rbx, rax                  ; int** rows

    mov     ecx, [rsp + 16]
    movsxd  rdi, ecx
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     r12, rax                  ; int* data

    mov     ecx, [rsp + 0]
    movsxd  rdi, ecx
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     r13, rax                  ; int* colSizes

    ; 行指针与列数
    xor     r14d, r14d                ; i
.rowptr:
    cmp     r14d, [rsp + 0]
    jge     .ptrdone
    mov     eax, r14d
    imul    eax, [rsp + 24]           ; i*c
    movsxd  rdx, eax
    lea     rcx, [r12 + rdx*4]
    movsxd  rdx, r14d
    mov     [rbx + rdx*8], rcx
    mov     eax, [rsp + 24]
    mov     [r13 + rdx*4], eax
    inc     r14d
    jmp     .rowptr
.ptrdone:
    ; 平铺拷贝
    xor     r14d, r14d                ; k
.flat:
    cmp     r14d, [rsp + 16]
    jge     .flatdone
    mov     eax, r14d
    xor     edx, edx
    div     dword [rsp + 48]          ; eax = k/m, edx = k%m
    mov     rsi, [rsp + 8]
    cdqe
    mov     rsi, [rsi + rax*8]        ; nums[k/m]
    movsxd  rdx, edx
    mov     eax, [rsi + rdx*4]        ; [k%m]
    movsxd  rdx, r14d
    mov     [r12 + rdx*4], eax
    inc     r14d
    jmp     .flat
.flatdone:
    mov     rdi, [rsp + 32]
    mov     eax, [rsp + 0]
    mov     [rdi], eax
    mov     rdi, [rsp + 40]
    mov     [rdi], r13
    mov     rax, rbx
    jmp     .done
.null:
    mov     rdi, [rsp + 40]
    mov     qword [rdi], 0
    xor     eax, eax
.done:
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret