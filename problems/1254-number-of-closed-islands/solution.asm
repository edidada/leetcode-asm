; LeetCode 1254. Number of Closed Islands
; int closedIsland(int** grid, int gridSize, int* gridColSize)
;
; 先把与边界连通的 0 全部改成 1，再统计剩下的 0 连通块个数。

section .bss
align 16
g_ptr:  resq 1
g_rows: resd 1
g_cols: resd 1
stk:    resd 20000
spn:    resd 1

section .text
global closedIsland
closedIsland:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     [rel g_ptr], rdi
    mov     [rel g_rows], esi
    mov     eax, [rdx]
    mov     [rel g_cols], eax

    mov     r12d, esi                 ; rows
    mov     r13d, eax                 ; cols

    ; 左右两列
    xor     r14d, r14d
.edge_lr:
    cmp     r14d, r12d
    jge     .top_bot
    mov     edi, 0
    mov     esi, r14d
    call    try
    mov     edi, r13d
    dec     edi
    mov     esi, r14d
    call    try
    inc     r14d
    jmp     .edge_lr

.top_bot:
    xor     r14d, r14d
.edge_tb:
    cmp     r14d, r13d
    jge     .count
    mov     edi, r14d
    mov     esi, 0
    call    try
    mov     edi, r14d
    mov     esi, r12d
    dec     esi
    call    try
    inc     r14d
    jmp     .edge_tb

.count:
    xor     r15d, r15d                ; 答案
    xor     r14d, r14d
.rl:
    cmp     r14d, r12d
    jge     .fin
    xor     ebx, ebx
.cl:
    cmp     ebx, r13d
    jge     .rn
    mov     rax, [rel g_ptr]
    movsxd  rcx, r14d
    mov     rcx, [rax + rcx*8]
    movsxd  rdx, ebx
    cmp     dword [rcx + rdx*4], 0
    jne     .cn
    mov     edi, ebx
    mov     esi, r14d
    call    flood
    inc     r15d
.cn:
    inc     ebx
    jmp     .cl
.rn:
    inc     r14d
    jmp     .rl
.fin:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void try(int c, int r) —— 若为 0 则 flood
try:
    push    rdi
    push    rsi
    mov     rax, [rel g_ptr]
    movsxd  rcx, esi
    mov     rcx, [rax + rcx*8]
    movsxd  rdx, edi
    cmp     dword [rcx + rdx*4], 0
    jne     .out
    call    flood
.out:
    pop     rsi
    pop     rdi
    ret

; void flood(int c, int r) —— 起点必为 0
flood:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12d, edi                 ; 起始 c
    mov     r13d, esi                 ; 起始 r
    mov     r14d, [rel g_cols]

    lea     r15, [rel stk]

    ; 标记起点并入栈
    mov     rax, [rel g_ptr]
    movsxd  rcx, r13d
    mov     rcx, [rax + rcx*8]
    movsxd  rdx, r12d
    mov     dword [rcx + rdx*4], 1
    mov     eax, r13d
    imul    eax, r14d
    add     eax, r12d
    mov     [r15], eax
    mov     dword [rel spn], 1

.loop:
    mov     ecx, [rel spn]
    test    ecx, ecx
    jz      .out
    dec     ecx
    mov     [rel spn], ecx
    mov     eax, [r15 + rcx*4]        ; p
    xor     edx, edx
    div     r14d                      ; eax=r, edx=c
    mov     ebx, eax
    mov     r12d, edx

    ; 四个方向
    mov     esi, ebx
    dec     esi                       ; r-1
    mov     edi, r12d
    call    .push
    mov     esi, ebx
    inc     esi
    mov     edi, r12d
    call    .push
    mov     esi, ebx
    mov     edi, r12d
    dec     edi
    call    .push
    mov     esi, ebx
    mov     edi, r12d
    inc     edi
    call    .push
    jmp     .loop

.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void push(int c, int r)：越界/非 0 忽略，否则标 1 入栈
.push:
    push    rax
    push    rcx
    push    rdx
    push    r10
    push    r11
    test    esi, esi
    js      .pout
    cmp     esi, [rel g_rows]
    jge     .pout
    test    edi, edi
    js      .pout
    cmp     edi, r14d
    jge     .pout
    mov     rax, [rel g_ptr]
    movsxd  rcx, esi
    mov     rcx, [rax + rcx*8]
    movsxd  rdx, edi
    cmp     dword [rcx + rdx*4], 0
    jne     .pout
    mov     dword [rcx + rdx*4], 1
    mov     eax, esi
    imul    eax, r14d
    add     eax, edi
    mov     ecx, [rel spn]
    mov     [r15 + rcx*4], eax
    inc     ecx
    mov     [rel spn], ecx
.pout:
    pop     r11
    pop     r10
    pop     rdx
    pop     rcx
    pop     rax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits