; LeetCode 210. Course Schedule II
; int *findOrder(int numCourses, int **prerequisites, int prerequisitesSize,
;                int *prerequisitesColSize, int *returnSize)
;
; Kahn 拓扑排序，出队顺序即合法修课顺序；有环时返回空数组。

default rel

section .bss
align 4
head210:  resd 2005
indeg210: resd 2005
to210:    resd 5005
nxt210:   resd 5005
q210:     resd 2005
res210:   resd 2005
m210:     resd 1

section .text

global findOrder
findOrder:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi
    mov     rbp, rsi
    mov     [m210], edx
    mov     r15, rcx
    mov     dword [r15], 0
    lea     r13, [rel head210]
    lea     r14, [rel indeg210]
    lea     rbx, [rel to210]
    lea     r11, [rel nxt210]

    test    r12d, r12d
    jz      .empty_start

    xor     ecx, ecx
.init:
    cmp     ecx, r12d
    jge     .init_done
    mov     dword [r13 + rcx*4], -1
    mov     dword [r14 + rcx*4], 0
    inc     ecx
    jmp     .init
.init_done:
    xor     r9d, r9d
.edges:
    cmp     r9d, [m210]
    jge     .edges_done
    mov     rax, [rbp + r9*8]
    mov     ecx, [rax]
    mov     edx, [rax + 4]
    mov     [rbx + r9*4], ecx
    mov     eax, [r13 + rdx*4]
    mov     [r11 + r9*4], eax
    mov     [r13 + rdx*4], r9d
    inc     dword [r14 + rcx*4]
    inc     r9d
    jmp     .edges
.edges_done:
    lea     r10, [rel q210]
    xor     ecx, ecx
    xor     edx, edx
.zero:
    cmp     ecx, r12d
    jge     .zero_done
    cmp     dword [r14 + rcx*4], 0
    jne     .z_next
    mov     [r10 + rdx*4], ecx
    inc     edx
.z_next:
    inc     ecx
    jmp     .zero
.zero_done:
    lea     rdi, [rel res210]
    xor     ecx, ecx
    xor     r8d, r8d
    xor     esi, esi
.bfs:
    cmp     ecx, edx
    jge     .bfs_done
    mov     eax, [r10 + rcx*4]
    inc     ecx
    mov     [rdi + r8*4], eax
    inc     r8d
    inc     esi
    mov     r9d, [r13 + rax*4]
.nb:
    cmp     r9d, -1
    je      .bfs
    mov     r11d, [rbx + r9*4]
    dec     dword [r14 + r11*4]
    jnz     .nb_next
    mov     [r10 + rdx*4], r11d
    inc     edx
.nb_next:
    lea     rax, [rel nxt210]
    mov     r9d, [rax + r9*4]
    jmp     .nb
.bfs_done:
    cmp     esi, r12d
    jne     .empty_start
    mov     [r15], r8d
    mov     rax, rdi
    jmp     .ret
.empty_start:
    lea     rax, [rel res210]
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret