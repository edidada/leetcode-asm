; LeetCode 1034. Coloring A Border
; int** colorBorder(int** grid, int gridSize, int* gridColSize, int row, int col,
;                   int color, int* returnSize, int** returnColumnSizes)
;
; 先拷贝一份结果矩阵，再用「反复传播」求出 (row,col) 所在的同值连通块，
; 最后把连通块里贴边或四邻不同值的格子染成 color。

extern malloc

section .rodata
align 4
cb_dr: dd 0, 0, 1, -1
cb_dc: dd 1, -1, 0, 0

section .bss
align 4
cb_vis: resb 10404

section .text
global colorBorder
colorBorder:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     rbx, rdi
    mov     ebp, esi
    mov     r12d, [rdx]
    mov     r13d, ecx
    mov     r14d, r8d
    mov     r15d, r9d
    mov     rax, [rsp + 112]
    mov     [rsp + 0], rax
    mov     rax, [rsp + 120]
    mov     [rsp + 8], rax

    movsxd  rax, r13d
    mov     rsi, [rbx + rax*8]
    movsxd  rcx, r14d
    mov     eax, [rsi + rcx*4]
    mov     [rsp + 40], eax

    movsxd  rdi, ebp
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     [rsp + 16], rax

    movsxd  rdi, ebp
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     [rsp + 24], rax

    mov     eax, ebp
    imul    eax, r12d
    movsxd  rdi, eax
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     [rsp + 32], rax

    xor     r8d, r8d
.cp:
    cmp     r8d, ebp
    jge     .cpd
    mov     eax, r8d
    imul    eax, r12d
    movsxd  rax, eax
    mov     r9, [rsp + 32]
    lea     r9, [r9 + rax*4]
    mov     r10, [rsp + 16]
    movsxd  rcx, r8d
    mov     [r10 + rcx*8], r9
    mov     r10, [rsp + 24]
    mov     [r10 + rcx*4], r12d
    movsxd  rax, r8d
    mov     rsi, [rbx + rax*8]
    xor     ecx, ecx
.cc:
    cmp     ecx, r12d
    jge     .ccd
    mov     edx, [rsi + rcx*4]
    mov     [r9 + rcx*4], edx
    inc     ecx
    jmp     .cc
.ccd:
    inc     r8d
    jmp     .cp
.cpd:
    lea     rdi, [rel cb_vis]
    xor     eax, eax
    mov     ecx, ebp
    imul    ecx, r12d
    rep stosb

    mov     eax, r13d
    imul    eax, r12d
    add     eax, r14d
    lea     r10, [rel cb_vis]
    movsxd  rdx, eax
    mov     byte [r10 + rdx], 1

.fill:
    xor     r11d, r11d
    xor     r8d, r8d
.frow:
    cmp     r8d, ebp
    jge     .frowd
    xor     r9d, r9d
.fcol:
    cmp     r9d, r12d
    jge     .fcold
    mov     eax, r8d
    imul    eax, r12d
    add     eax, r9d
    movsxd  rdx, eax
    lea     r10, [rel cb_vis]
    cmp     byte [r10 + rdx], 0
    jne     .fnext
    movsxd  rax, r8d
    mov     rsi, [rbx + rax*8]
    movsxd  rcx, r9d
    mov     esi, [rsi + rcx*4]
    cmp     esi, [rsp + 40]
    jne     .fnext
    test    r9d, r9d
    jz      .nl
    mov     eax, edx
    dec     eax
    cmp     byte [r10 + rax], 0
    jne     .hit
.nl:
    mov     eax, r9d
    inc     eax
    cmp     eax, r12d
    jge     .nr
    mov     eax, edx
    inc     eax
    cmp     byte [r10 + rax], 0
    jne     .hit
.nr:
    test    r8d, r8d
    jz      .nu
    mov     eax, edx
    sub     eax, r12d
    cmp     byte [r10 + rax], 0
    jne     .hit
.nu:
    mov     eax, r8d
    inc     eax
    cmp     eax, ebp
    jge     .fnext
    mov     eax, edx
    add     eax, r12d
    cmp     byte [r10 + rax], 0
    je      .fnext
.hit:
    mov     byte [r10 + rdx], 1
    mov     r11d, 1
.fnext:
    inc     r9d
    jmp     .fcol
.fcold:
    inc     r8d
    jmp     .frow
.frowd:
    test    r11d, r11d
    jnz     .fill

    xor     r8d, r8d
.crow:
    cmp     r8d, ebp
    jge     .crowd
    xor     r9d, r9d
.ccol:
    cmp     r9d, r12d
    jge     .ccold
    mov     eax, r8d
    imul    eax, r12d
    add     eax, r9d
    movsxd  rdx, eax
    lea     r10, [rel cb_vis]
    cmp     byte [r10 + rdx], 0
    je      .cnext
    xor     ecx, ecx
.nb:
    cmp     ecx, 4
    jge     .cnext
    lea     rax, [rel cb_dr]
    movsxd  rdx, ecx
    mov     r11d, [rax + rdx*4]
    add     r11d, r8d
    lea     rax, [rel cb_dc]
    mov     edx, [rax + rdx*4]
    add     edx, r9d
    test    r11d, r11d
    js      .border
    cmp     r11d, ebp
    jge     .border
    test    edx, edx
    js      .border
    cmp     edx, r12d
    jge     .border
    movsxd  rax, r11d
    mov     rsi, [rbx + rax*8]
    movsxd  rax, edx
    mov     esi, [rsi + rax*4]
    cmp     esi, [rsp + 40]
    jne     .border
    inc     ecx
    jmp     .nb
.border:
    mov     rax, [rsp + 16]
    movsxd  rcx, r8d
    mov     rax, [rax + rcx*8]
    movsxd  rcx, r9d
    mov     [rax + rcx*4], r15d
.cnext:
    inc     r9d
    jmp     .ccol
.ccold:
    inc     r8d
    jmp     .crow
.crowd:
    mov     rax, [rsp + 0]
    mov     [rax], ebp
    mov     rax, [rsp + 8]
    mov     rdx, [rsp + 24]
    mov     [rax], rdx
    mov     rax, [rsp + 16]

    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits