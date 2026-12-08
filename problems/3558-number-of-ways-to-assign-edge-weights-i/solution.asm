; LeetCode 3558. Number of Ways to Assign Edge Weights I
; int assignEdgeWeights(int **edges, int edgesSize, int *edgesColSize)
; 树以 1 为根，设最大深度为 d（边数）。每条边权只能取 1 或 2，
; d 条边总权为奇数的方案数是 2^(d-1)（d >= 1）。
; 先用邻接表 + BFS 求出最大深度，再快速幂取模。
;
; System V AMD64 ABI: rdi = edges, esi = edgesSize, rdx = edgesColSize

default rel

section .bss
align 4
ae_head:
    resd 100001
ae_to:
    resd 200002
ae_next:
    resd 200002
ae_queue:
    resd 100001
ae_depth:
    resd 100001

section .text
global assignEdgeWeights
assignEdgeWeights:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, esi
    inc     r12d                    ; n = edgesSize + 1
    test    esi, esi
    jz      .zero

    mov     r13, rdi                ; edges
    mov     r14d, esi               ; edgesSize
    lea     r15, [rel ae_head]
    lea     rbx, [rel ae_to]
    lea     r11, [rel ae_next]

    xor     ecx, ecx
.init_head:
    cmp     ecx, r12d
    jg      .build
    mov     dword [r15 + rcx*4], -1
    inc     ecx
    jmp     .init_head

.build:
    xor     ecx, ecx
.edge:
    cmp     ecx, r14d
    jge     .bfs_init
    mov     rax, qword [r13 + rcx*8]
    mov     edx, dword [rax]        ; u
    mov     eax, dword [rax + 4]    ; v
    lea     r8d, [rcx + rcx]        ; 2e
    lea     r9d, [r8 + 1]           ; 2e + 1

    mov     dword [rbx + r8*4], eax
    mov     r10d, dword [r15 + rdx*4]
    mov     dword [r11 + r8*4], r10d
    mov     dword [r15 + rdx*4], r8d

    mov     dword [rbx + r9*4], edx
    mov     r10d, dword [r15 + rax*4]
    mov     dword [r11 + r9*4], r10d
    mov     dword [r15 + rax*4], r9d

    inc     ecx
    jmp     .edge

.bfs_init:
    lea     r13, [rel ae_to]
    lea     r14, [rel ae_next]
    lea     rbx, [rel ae_depth]

    xor     ecx, ecx
.init_depth:
    cmp     ecx, r12d
    jg      .start
    mov     dword [rbx + rcx*4], -1
    inc     ecx
    jmp     .init_depth

.start:
    lea     r11, [rel ae_queue]
    mov     dword [r11], 1
    mov     dword [rbx + 4], 0
    xor     r8d, r8d                ; head
    mov     r9d, 1                  ; tail
    xor     r10d, r10d              ; max depth

.bfs:
    cmp     r8d, r9d
    jge     .pow
    mov     ecx, dword [r11 + r8*4]
    inc     r8d
    mov     edx, dword [rbx + rcx*4]
    inc     edx
    mov     eax, dword [r15 + rcx*4]
.adj:
    cmp     eax, -1
    je      .bfs
    mov     esi, dword [r13 + rax*4]
    cmp     dword [rbx + rsi*4], -1
    jne     .adj_next
    mov     dword [rbx + rsi*4], edx
    cmp     edx, r10d
    jle     .no_max
    mov     r10d, edx
.no_max:
    mov     dword [r11 + r9*4], esi
    inc     r9d
.adj_next:
    mov     eax, dword [r14 + rax*4]
    jmp     .adj

.pow:
    test    r10d, r10d
    jz      .zero
    dec     r10d
    mov     eax, 1
    mov     ecx, 1000000007
.pow_loop:
    test    r10d, r10d
    jz      .done
    add     eax, eax
    cmp     eax, ecx
    jl      .no_mod
    sub     eax, ecx
.no_mod:
    dec     r10d
    jmp     .pow_loop

.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

.zero:
    xor     eax, eax
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
