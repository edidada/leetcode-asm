; LeetCode 1605. Find Valid Matrix Given Row and Column Sums
; int** restoreMatrix(int* rowSum, int rowSumSize, int* colSum, int colSumSize, int* returnSize, int** returnColumnSizes)
;
; 贪心：每个格子取 min(剩余 rowSum, 剩余 colSum)，然后从对应的和中扣除。

section .bss
grid05:  resd 250000
rowp05:  resq 505
colsz05: resd 505

section .text
global restoreMatrix
restoreMatrix:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48
    mov     rbp, rsp

    mov     rbx, rdi                 ; rowSum
    mov     r12d, esi                ; m
    mov     r13, rdx                 ; colSum
    mov     r14d, ecx                ; n
    mov     [rbp], r8                ; returnSize
    mov     [rbp+8], r9              ; returnColumnSizes
    lea     r15, [rel grid05]
    ; 设置 returnColumnSizes
    mov     rax, [rbp]               ; returnSize
    mov     [rax], r12d
    lea     r8, [rel colsz05]
    xor     ecx, ecx
.rc:
    cmp     ecx, r12d
    jge     .rcd
    movsxd  rax, ecx
    mov     [r8 + rax*4], r14d
    inc     ecx
    jmp     .rc
.rcd:
    mov     rax, [rbp+8]             ; returnColumnSizes
    mov     [rax], r8

    lea     r9, [rel rowp05]
    xor     ecx, ecx
    ; 建立行指针
.rp:
    cmp     ecx, r12d
    jge     .rpd
    mov     eax, ecx
    imul    eax, r14d
    movsxd  rax, eax
    lea     rdx, [r15 + rax*4]
    movsxd  rcx, ecx
    mov     [r9 + rcx*8], rdx
    inc     ecx
    jmp     .rp
.rpd:
    ; 填充
    xor     r10d, r10d               ; i
.ri:
    cmp     r10d, r12d
    jge     .rid
    xor     r11d, r11d               ; j
.cj:
    cmp     r11d, r14d
    jge     .cjd
    movsxd  rax, r10d
    mov     eax, [rbx + rax*4]       ; rv
    movsxd  rdx, r11d
    mov     edx, [r13 + rdx*4]       ; cv
    cmp     eax, edx
    jle     .use1
    mov     eax, edx
.use1:
    ; grid[i][j] = eax
    movsxd  rcx, r10d
    mov     rcx, [r9 + rcx*8]
    movsxd  rdx, r11d
    mov     [rcx + rdx*4], eax
    ; rowSum[i] -= eax; colSum[j] -= eax
    movsxd  rcx, r10d
    sub     [rbx + rcx*4], eax
    movsxd  rcx, r11d
    sub     [r13 + rcx*4], eax
    inc     r11d
    jmp     .cj
.cjd:
    inc     r10d
    jmp     .ri
.rid:
    lea     rax, [rel rowp05]
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
