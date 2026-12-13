; LeetCode 785. Is Graph Bipartite?
; bool isBipartite(int **graph, int graphSize, int *graphColSize)
;
; 逐点 BFS 二染色：未染色的邻点染成相反颜色，若邻点已染色且与当前同色说明冲突。

default rel

section .bss
color785: resd 128
q785:     resd 256

section .text

global isBipartite
isBipartite:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     rbp, rdx
    lea     r14, [color785]
    lea     r15, [q785]
    xor     ecx, ecx
.init:
    cmp     ecx, r13d
    jge     .initd
    mov     dword [r14 + rcx*4], -1
    inc     ecx
    jmp     .init
.initd:
    xor     ebx, ebx
.outer:
    cmp     ebx, r13d
    jge     .yes
    cmp     dword [r14 + rbx*4], -1
    jne     .nexts
    mov     dword [r14 + rbx*4], 0
    mov     [r15], ebx
    xor     r8d, r8d
    mov     r9d, 1
.bfs:
    cmp     r8d, r9d
    jge     .nexts
    mov     r10d, [r15 + r8*4]
    inc     r8d
    mov     r11d, [rbp + r10*4]
    xor     ecx, ecx
.nei:
    cmp     ecx, r11d
    jge     .bfs
    mov     rax, [r12 + r10*8]
    mov     edx, [rax + rcx*4]
    mov     esi, [r14 + rdx*4]
    cmp     esi, -1
    jne     .hasc
    mov     eax, [r14 + r10*4]
    xor     eax, 1
    mov     [r14 + rdx*4], eax
    mov     [r15 + r9*4], edx
    inc     r9d
    jmp     .nk
.hasc:
    cmp     esi, [r14 + r10*4]
    je      .no
.nk:
    inc     ecx
    jmp     .nei
.nexts:
    inc     ebx
    jmp     .outer
.yes:
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
