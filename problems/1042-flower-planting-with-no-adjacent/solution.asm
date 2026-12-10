; LeetCode 1042. Flower Planting With No Adjacent
; int* gardenNoAdj(int n, int** paths, int pathsSize, int* pathsColSize, int* returnSize)
;
; 每个点的度数最多 3，颜色有 4 种，所以按编号顺序贪心一定可行。
; 邻接表用「头插链表」的静态数组实现。

extern malloc

section .bss
align 4
gp_head: resd 10001
gp_nxt:  resd 40005
gp_to:   resd 40005

section .text
global gardenNoAdj
gardenNoAdj:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     r12d, edi
    mov     rbx, rsi
    mov     r13d, edx
    mov     [rsp + 0], r8

    lea     rdi, [rel gp_head]
    mov     eax, -1
    mov     ecx, r12d
    inc     ecx
    rep stosd

    xor     r14d, r14d
    xor     ecx, ecx
.be:
    cmp     ecx, r13d
    jge     .bed
    mov     rax, [rbx + rcx*8]
    mov     edx, [rax]
    mov     r8d, [rax + 4]

    lea     r9, [rel gp_to]
    movsxd  r10, r14d
    mov     [r9 + r10*4], r8d
    lea     r9, [rel gp_nxt]
    lea     r11, [rel gp_head]
    movsxd  r15, edx
    mov     r11d, [r11 + r15*4]
    mov     [r9 + r10*4], r11d
    lea     r9, [rel gp_head]
    mov     [r9 + r15*4], r14d
    inc     r14d

    lea     r9, [rel gp_to]
    movsxd  r10, r14d
    mov     [r9 + r10*4], edx
    lea     r9, [rel gp_nxt]
    lea     r11, [rel gp_head]
    movsxd  r15, r8d
    mov     r11d, [r11 + r15*4]
    mov     [r9 + r10*4], r11d
    lea     r9, [rel gp_head]
    mov     [r9 + r15*4], r14d
    inc     r14d

    inc     ecx
    jmp     .be
.bed:
    movsxd  rdi, r12d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     [rsp + 8], rax
    xor     ecx, ecx
    mov     rdx, rax
.zi:
    cmp     ecx, r12d
    jge     .zid
    movsxd  r8, ecx
    mov     dword [rdx + r8*4], 0
    inc     ecx
    jmp     .zi
.zid:
    mov     r8d, 1
.v:
    cmp     r8d, r12d
    jg      .vd
    mov     dword [rsp + 16], 0
    mov     dword [rsp + 20], 0
    mov     dword [rsp + 24], 0
    mov     dword [rsp + 28], 0
    mov     dword [rsp + 32], 0
    lea     r9, [rel gp_head]
    movsxd  rax, r8d
    mov     ecx, [r9 + rax*4]
.adj:
    cmp     ecx, -1
    je      .adjd
    lea     r9, [rel gp_to]
    movsxd  rax, ecx
    mov     edx, [r9 + rax*4]
    mov     r10, [rsp + 8]
    movsxd  rax, edx
    mov     edx, [r10 + rax*4 - 4]
    test    edx, edx
    jz      .nx
    movsxd  rax, edx
    mov     dword [rsp + 16 + rax*4], 1
.nx:
    lea     r9, [rel gp_nxt]
    movsxd  rax, ecx
    mov     ecx, [r9 + rax*4]
    jmp     .adj
.adjd:
    mov     edx, 1
.pick:
    movsxd  rax, edx
    cmp     dword [rsp + 16 + rax*4], 0
    je      .got
    inc     edx
    jmp     .pick
    .got:
    mov     r10, [rsp + 8]
    movsxd  rax, r8d
    mov     [r10 + rax*4 - 4], edx
    inc     r8d
    jmp     .v
.vd:
    mov     rax, [rsp + 0]
    mov     [rax], r12d
    mov     rax, [rsp + 8]
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits