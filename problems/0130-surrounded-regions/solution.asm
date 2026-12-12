; LeetCode 130. Surrounded Regions
; void solve(char **board, int rows, int *colSize)
;
; 从四边的 'O' 出发做栈式洪水填充，临时标成 '#'；最后 '#' 还原成 'O'，剩下的 'O' 改成 'X'。

default rel

extern malloc
extern free

section .text

global solve
solve:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     r14, rdi
    mov     r12d, esi
    test    r12d, r12d
    jz      .done
    mov     rax, [rdx]
    mov     r13d, [rax]
    test    r13d, r13d
    jz      .done

    mov     eax, r12d
    imul    eax, r13d
    mov     edi, eax
    imul    edi, edi, 4
    call    malloc wrt ..plt
    mov     rbx, rax
    xor     ebp, ebp

    xor     r15d, r15d
.top:
    cmp     r15d, r13d
    jge     .topd
    mov     edi, r15d
    call    .try
    mov     eax, r12d
    dec     eax
    imul    eax, r13d
    add     eax, r15d
    mov     edi, eax
    call    .try
    inc     r15d
    jmp     .top
.topd:
    xor     r15d, r15d
.left:
    cmp     r15d, r12d
    jge     .bfs
    mov     eax, r15d
    imul    eax, r13d
    mov     edi, eax
    call    .try
    mov     eax, r15d
    inc     eax
    imul    eax, r13d
    dec     eax
    mov     edi, eax
    call    .try
    inc     r15d
    jmp     .left
.bfs:
    test    ebp, ebp
    jz      .flip
    dec     ebp
    mov     r10d, [rbx + rbp*4]
    mov     eax, r10d
    xor     edx, edx
    div     r13d
    mov     r8d, eax
    mov     r9d, edx
    test    r8d, r8d
    jz      .noup
    mov     edi, r10d
    sub     edi, r13d
    call    .try
.noup:
    mov     eax, r8d
    inc     eax
    cmp     eax, r12d
    jge     .nodn
    mov     edi, r10d
    add     edi, r13d
    call    .try
.nodn:
    test    r9d, r9d
    jz      .nolft
    mov     edi, r10d
    dec     edi
    call    .try
.nolft:
    mov     eax, r9d
    inc     eax
    cmp     eax, r13d
    jge     .bfs
    mov     edi, r10d
    inc     edi
    call    .try
    jmp     .bfs

; edi = 一维下标：若是 'O' 就标 '#' 并压栈
.try:
    mov     eax, edi
    xor     edx, edx
    div     r13d
    mov     rcx, [r14 + rax*8]
    cmp     byte [rcx + rdx], 79
    jne     .tryret
    mov     byte [rcx + rdx], 35
    mov     [rbx + rbp*4], edi
    inc     ebp
.tryret:
    ret

.flip:
    xor     r8d, r8d
.fl_r:
    cmp     r8d, r12d
    jge     .fin
    mov     rcx, [r14 + r8*8]
    xor     r9d, r9d
.fl_c:
    cmp     r9d, r13d
    jge     .fl_rn
    mov     al, [rcx + r9]
    cmp     al, 35
    jne     .chk_o
    mov     byte [rcx + r9], 79
    jmp     .fl_cn
.chk_o:
    cmp     al, 79
    jne     .fl_cn
    mov     byte [rcx + r9], 88
.fl_cn:
    inc     r9d
    jmp     .fl_c
.fl_rn:
    inc     r8d
    jmp     .fl_r
.fin:
    mov     rdi, rbx
    call    free wrt ..plt
.done:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits