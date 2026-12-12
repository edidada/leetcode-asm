; LeetCode 113. Path Sum II
; int **pathSum(struct TreeNode *root, int targetSum, int *returnSize, int **returnColumnSizes)

default rel

%define MAXD 128
%define MAXR 512

section .bss
align 8
ps_path: resd MAXD
ps_buf:  resd MAXR * MAXD
ps_cols: resd MAXR
ps_out:  resq MAXR
ps_cnt:  resd 1
ps_dep:  resd 1
ps_tgt:  resd 1

section .text

; void p13_rec(struct TreeNode *node, int sum)
p13_rec:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    add     r13d, [r12]

    mov     r14d, [rel ps_dep]
    lea     rax, [rel ps_path]
    movsxd  rcx, r14d
    mov     edx, [r12]
    mov     [rax + rcx*4], edx
    inc     r14d
    mov     [rel ps_dep], r14d

    mov     rax, [r12 + 8]
    mov     rdx, [r12 + 16]
    test    rax, rax
    jnz     .branch
    test    rdx, rdx
    jnz     .branch
    cmp     r13d, [rel ps_tgt]
    jne     .pop
    ; emit
    mov     eax, [rel ps_cnt]
    imul    eax, eax, MAXD
    lea     rdi, [rel ps_buf]
    movsxd  rax, eax
    lea     rdi, [rdi + rax*4]
    lea     rsi, [rel ps_path]
    mov     ecx, r14d
.copy:
    test    ecx, ecx
    jz      .copied
    mov     edx, [rsi]
    mov     [rdi], edx
    add     rsi, 4
    add     rdi, 4
    dec     ecx
    jmp     .copy
.copied:
    mov     eax, [rel ps_cnt]
    imul    edx, eax, MAXD
    lea     rcx, [rel ps_buf]
    movsxd  rdx, edx
    lea     rcx, [rcx + rdx*4]
    lea     rdx, [rel ps_out]
    movsxd  rax, eax
    mov     [rdx + rax*8], rcx
    lea     rdx, [rel ps_cols]
    mov     [rdx + rax*4], r14d
    inc     eax
    mov     [rel ps_cnt], eax
    jmp     .pop

.branch:
    test    rax, rax
    jz      .right
    mov     rdi, rax
    mov     esi, r13d
    call    p13_rec
.right:
    mov     rax, [r12 + 16]
    test    rax, rax
    jz      .pop
    mov     rdi, rax
    mov     esi, r13d
    call    p13_rec

.pop:
    dec     r14d
    mov     [rel ps_dep], r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global pathSum
pathSum:
    push    rbx
    push    r12

    mov     r12, rcx                 ; returnColumnSizes
    mov     [rel ps_tgt], edx
    mov     dword [rel ps_cnt], 0
    mov     dword [rel ps_dep], 0

    sub     rsp, 24
    mov     [rsp], rsi               ; returnSize
    test    rdi, rdi
    jz      .pdone
    xor     esi, esi
    call    p13_rec
.pdone:
    mov     rsi, [rsp]
    mov     eax, [rel ps_cnt]
    mov     [rsi], eax
    lea     rax, [rel ps_cols]
    mov     [r12], rax
    lea     rax, [rel ps_out]
    add     rsp, 24

    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
