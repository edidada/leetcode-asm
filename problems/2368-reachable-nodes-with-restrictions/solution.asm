; LeetCode 2368. Reachable Nodes With Restrictions
; int reachableNodes(int n, int **edges, int edgesSize,
;                    int *edgesColSize, int *restricted, int restrictedSize)
; 先由边表建立邻接表（链式前向星），把受限节点标记为已访问，
; 再从节点 0 做迭代 DFS，统计能到达的节点数。
;
; System V AMD64 ABI: rdi = n, rsi = edges, edx = edgesSize,
;                     rcx = edgesColSize, r8 = restricted, r9d = restrictedSize

default rel

section .bss
align 4
rn_head:
    resd 100000
rn_next:
    resd 200000
rn_to:
    resd 200000
rn_mark:
    resb 100000                     ; 0 = 未访问, 1 = 受限, 2 = 已访问
rn_stack:
    resd 100000

section .text
global reachableNodes
reachableNodes:
    push    r12
    push    r13
    push    r14
    push    r15
    lea     r10, [rel rn_head]
    mov     r11d, edi               ; n
    xor     ecx, ecx
.init:
    cmp     ecx, r11d
    jge     .init_done
    mov     dword [r10 + rcx*4], -1
    inc     ecx
    jmp     .init
.init_done:
    lea     r15, [rel rn_mark]
    xor     ecx, ecx
.clear_mark:
    cmp     ecx, r11d
    jge     .clear_done
    mov     byte [r15 + rcx], 0
    inc     ecx
    jmp     .clear_mark
.clear_done:
    xor     ecx, ecx
.mark:
    cmp     ecx, r9d
    jge     .mark_done
    mov     eax, [r8 + rcx*4]
    mov     byte [r15 + rax], 1
    inc     ecx
    jmp     .mark
.mark_done:
    lea     r12, [rel rn_next]
    lea     r13, [rel rn_to]
    xor     r14d, r14d              ; adjacency slot counter
    xor     ecx, ecx                ; edge index
.edges:
    cmp     ecx, edx
    jge     .edges_done
    mov     rax, [rsi + rcx*8]
    mov     r8d, [rax]              ; u
    mov     r9d, [rax + 4]          ; v
    mov     [r13 + r14*4], r9d
    mov     eax, [r10 + r8*4]
    mov     [r12 + r14*4], eax
    mov     [r10 + r8*4], r14d
    inc     r14d
    mov     [r13 + r14*4], r8d
    mov     eax, [r10 + r9*4]
    mov     [r12 + r14*4], eax
    mov     [r10 + r9*4], r14d
    inc     r14d
    inc     ecx
    jmp     .edges
.edges_done:
    lea     r14, [rel rn_stack]     ; DFS stack
    mov     dword [r14], 0
    mov     ecx, 1                  ; stack pointer
    mov     byte [r15], 2           ; node 0 visited
    xor     r8d, r8d                ; reachable count
.dfs:
    test    ecx, ecx
    jz      .done
    dec     ecx
    mov     eax, [r14 + rcx*4]      ; current node
    inc     r8d
    mov     r9d, [r10 + rax*4]      ; adjacency index
.neigh:
    cmp     r9d, 0
    jl      .dfs
    mov     r11d, [r12 + r9*4]      ; next edge
    mov     edx, [r13 + r9*4]       ; neighbor
    cmp     byte [r15 + rdx], 0
    jne     .skip
    mov     byte [r15 + rdx], 2
    mov     [r14 + rcx*4], edx
    inc     ecx
.skip:
    mov     r9d, r11d
    jmp     .neigh
.done:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
