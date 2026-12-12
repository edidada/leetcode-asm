; LeetCode 1377. Frog Position After T Seconds
; double frogPosition(int n, int** edges, int edgesSize, int* edgesColSize,
;                     int t, int target)
;
; 在树上从 1 号点 DFS，每层概率均分给子节点；
; 到达 target 时若正好用了 t 秒或已无处可跳，则返回当前概率，否则为 0。

section .bss
align 8
h77:   resd 105
to77:  resd 210
nx77:  resd 210
dg77:  resd 105
gn77:  resd 1
gt77:  resd 1
gg77:  resd 1

section .text
; double frog_dfs(int node, int parent, int depth, double prob)
frog_dfs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 64
    mov     [rsp+32], edi
    mov     [rsp+36], esi
    mov     [rsp+40], edx
    movsd   [rsp+48], xmm0

    cmp     edi, [rel gg77]
    jne     .nt
    ; 到达 target
    lea     rsi, [rel dg77]
    movsxd  rax, edi
    mov     ecx, [rsi + rax*4]
    cmp     dword [rsp+36], 0
    je      .nc
    dec     ecx
.nc:
    test    ecx, ecx
    jz      .retp
    mov     eax, [rsp+40]
    cmp     eax, [rel gt77]
    jge     .retp
    jmp     .zero

.nt:
    mov     eax, [rsp+40]
    cmp     eax, [rel gt77]
    jge     .zero
    lea     rsi, [rel dg77]
    movsxd  rax, edi
    mov     ecx, [rsi + rax*4]
    cmp     dword [rsp+36], 0
    je      .nc2
    dec     ecx
.nc2:
    test    ecx, ecx
    jz      .zero
    ; p = prob / children
    cvtsi2sd xmm1, ecx
    movsd   xmm0, [rsp+48]
    divsd   xmm0, xmm1
    movsd   [rsp+56], xmm0
    pxor    xmm1, xmm1
    movsd   [rsp+24], xmm1
    lea     rsi, [rel h77]
    movsxd  rax, edi
    mov     ebx, [rsi + rax*4]
.lp:
    cmp     ebx, -1
    je      .lpd
    movsxd  r12, ebx
    lea     rdi, [rel to77]
    mov     edi, [rdi + r12*4]
    cmp     edi, [rsp+36]
    je      .lpn
    mov     esi, [rsp+32]
    mov     edx, [rsp+40]
    inc     edx
    movsd   xmm0, [rsp+56]
    call    frog_dfs
    movsd   xmm1, [rsp+24]
    addsd   xmm1, xmm0
    movsd   [rsp+24], xmm1
.lpn:
    lea     rsi, [rel nx77]
    mov     ebx, [rsi + r12*4]
    jmp     .lp
.lpd:
    movsd   xmm0, [rsp+24]
    jmp     .ret
.retp:
    movsd   xmm0, [rsp+48]
    jmp     .ret
.zero:
    pxor    xmm0, xmm0
.ret:
    add     rsp, 64
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global frogPosition
frogPosition:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     [rel gn77], edi
    mov     [rel gt77], r8d
    mov     [rel gg77], r9d
    mov     rbx, rsi
    mov     r12d, edx

    lea     rdi, [rel h77]
    mov     ecx, 105
    mov     eax, -1
    rep stosd
    lea     rdi, [rel dg77]
    mov     ecx, 105
    xor     eax, eax
    rep stosd

    xor     r13d, r13d
    xor     r14d, r14d
.eb:
    cmp     r13d, r12d
    jge     .ebd
    mov     rax, [rbx + r13*8]
    mov     ecx, [rax]
    mov     edx, [rax + 4]
    ; u -> v
    lea     rsi, [rel dg77]
    movsxd  r8, ecx
    inc     dword [rsi + r8*4]
    movsxd  r9, edx
    inc     dword [rsi + r9*4]
    lea     rdi, [rel h77]
    lea     r10, [rel to77]
    lea     r11, [rel nx77]
    mov     eax, [rdi + r8*4]
    mov     [r10 + r14*4], r9d
    mov     [r11 + r14*4], eax
    mov     [rdi + r8*4], r14d
    inc     r14d
    mov     eax, [rdi + r9*4]
    mov     [r10 + r14*4], r8d
    mov     [r11 + r14*4], eax
    mov     [rdi + r9*4], r14d
    inc     r14d
    inc     r13d
    jmp     .eb
.ebd:
    mov     rax, 0x3FF0000000000000
    movq    xmm0, rax
    mov     edi, 1
    xor     esi, esi
    xor     edx, edx
    call    frog_dfs
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits