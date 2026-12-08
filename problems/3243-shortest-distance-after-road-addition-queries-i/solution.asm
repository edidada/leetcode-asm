; LeetCode 3243. Shortest Distance After Road Addition Queries I
; int *shortestDistanceAfterQueries(int n, int **queries, int queriesSize,
;                                   int *queriesColSize, int *returnSize)
; 初始有链 0->1->...->n-1。每加入一条有向边后做一次 BFS，
; 结果存入静态数组返回。
;
; System V AMD64 ABI: edi = n, rsi = queries, edx = queriesSize,
;                     rcx = queriesColSize, r8 = returnSize

default rel

section .bss
align 4
b_head:
    resd 1005
b_to:
    resd 1005
b_next:
    resd 1005
b_dist:
    resd 1005
b_queue:
    resd 1005
b_res:
    resd 1005

section .text
global shortestDistanceAfterQueries
shortestDistanceAfterQueries:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; n
    mov     r13, rsi                ; queries
    mov     r14d, edx               ; queriesSize
    mov     r15, r8                 ; returnSize

    ; head[] = -1
    lea     rdi, [rel b_head]
    xor     ecx, ecx
.init_head:
    cmp     ecx, r12d
    jge     .head_done
    mov     dword [rdi + rcx*4], -1
    inc     ecx
    jmp     .init_head
.head_done:

    ; 初始链边 i -> i+1
    xor     ebx, ebx                ; edge count
    xor     ecx, ecx                ; i
.base_edges:
    mov     eax, r12d
    dec     eax
    cmp     ecx, eax
    jge     .base_done
    mov     edx, ecx
    inc     edx                     ; i + 1
    lea     rdi, [rel b_to]
    mov     dword [rdi + rbx*4], edx
    lea     rdi, [rel b_next]
    lea     r8, [rel b_head]
    mov     edx, dword [r8 + rcx*4]
    mov     dword [rdi + rbx*4], edx
    mov     dword [r8 + rcx*4], ebx
    inc     ebx
    inc     ecx
    jmp     .base_edges
.base_done:

    xor     ebp, ebp                ; query index
.query_loop:
    cmp     ebp, r14d
    jge     .done

    ; 加入当前查询边 u -> v
    mov     rax, [r13 + rbp*8]
    mov     r9d, dword [rax]        ; u
    mov     r10d, dword [rax + 4]   ; v
    lea     rdi, [rel b_to]
    mov     dword [rdi + rbx*4], r10d
    lea     rdi, [rel b_next]
    lea     r8, [rel b_head]
    mov     edx, dword [r8 + r9*4]
    mov     dword [rdi + rbx*4], edx
    mov     dword [r8 + r9*4], ebx
    inc     ebx

    ; BFS
    lea     r10, [rel b_dist]
    xor     ecx, ecx
.clear_dist:
    cmp     ecx, r12d
    jge     .dist_done
    mov     dword [r10 + rcx*4], -1
    inc     ecx
    jmp     .clear_dist
.dist_done:
    mov     dword [r10], 0
    lea     r11, [rel b_queue]
    mov     dword [r11], 0
    xor     ecx, ecx                ; queue head
    mov     edx, 1                  ; queue tail
.bfs:
    cmp     ecx, edx
    jge     .bfs_done
    mov     eax, dword [r11 + rcx*4]
    inc     ecx
    mov     r9d, r12d
    dec     r9d
    cmp     eax, r9d
    je      .bfs_done
    lea     rdi, [rel b_head]
    mov     esi, dword [rdi + rax*4]
.edge_loop:
    cmp     esi, -1
    je      .bfs
    lea     rdi, [rel b_to]
    mov     r8d, dword [rdi + rsi*4]    ; y
    cmp     dword [r10 + r8*4], -1
    jne     .edge_next
    mov     r9d, dword [r10 + rax*4]
    inc     r9d
    mov     dword [r10 + r8*4], r9d
    mov     dword [r11 + rdx*4], r8d
    inc     edx
.edge_next:
    lea     rdi, [rel b_next]
    mov     esi, dword [rdi + rsi*4]
    jmp     .edge_loop

.bfs_done:
    mov     eax, r12d
    dec     eax
    mov     eax, dword [r10 + rax*4]
    lea     rdi, [rel b_res]
    mov     dword [rdi + rbp*4], eax
    inc     ebp
    jmp     .query_loop

.done:
    mov     dword [r15], r14d
    lea     rax, [rel b_res]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
