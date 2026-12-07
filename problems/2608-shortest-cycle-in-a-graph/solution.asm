; LeetCode 2608. Shortest Cycle in a Graph
; int findShortestCycle(int n, int **edges, int edgesSize, int *edgesColSize)
; 对每个起点做 BFS；遇到已访问且不是父结点的邻居时得到环
;   环长 = dist[u] + dist[v] + 1
; 取所有起点中的最小值；无环返回 -1。
;
; System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize, rcx = edgesColSize

default rel

section .bss
align 4
sc_deg:   resd 4096
sc_start: resd 4097
sc_cur:   resd 4096
sc_adj:   resd 8192
sc_dist:  resd 4096
sc_par:   resd 4096
sc_queue: resd 4096

section .text
global findShortestCycle
findShortestCycle:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; n
    mov     r13, rsi                ; edges
    mov     r14d, edx               ; edgesSize

    ; 统计度数
    lea     rbx, [rel sc_deg]
    xor     eax, eax
.zero_deg:
    cmp     eax, r12d
    jge     .degree
    mov     dword [rbx + rax*4], 0
    inc     eax
    jmp     .zero_deg

.degree:
    xor     ecx, ecx
.degree_loop:
    cmp     ecx, r14d
    jge     .start
    mov     rax, qword [r13 + rcx*8]
    mov     edx, dword [rax]        ; u
    mov     esi, dword [rax + 4]    ; v
    inc     dword [rbx + rdx*4]
    inc     dword [rbx + rsi*4]
    inc     ecx
    jmp     .degree_loop

.start:
    ; 前缀和得到 CSR 起点
    lea     rbp, [rel sc_start]
    mov     dword [rbp], 0
    xor     eax, eax
.prefix:
    cmp     eax, r12d
    jge     .cursor
    mov     ecx, dword [rbx + rax*4]
    add     ecx, dword [rbp + rax*4]
    mov     dword [rbp + rax*4 + 4], ecx
    inc     eax
    jmp     .prefix

.cursor:
    lea     r8, [rel sc_cur]
    xor     eax, eax
.cursor_loop:
    cmp     eax, r12d
    jge     .fill_start
    mov     ecx, dword [rbp + rax*4]
    mov     dword [r8 + rax*4], ecx
    inc     eax
    jmp     .cursor_loop

.fill_start:
    lea     r9, [rel sc_adj]
    xor     ecx, ecx
.fill:
    cmp     ecx, r14d
    jge     .bfs_setup
    mov     rax, qword [r13 + rcx*8]
    mov     edx, dword [rax]        ; u
    mov     esi, dword [rax + 4]    ; v
    mov     edi, dword [r8 + rdx*4]
    mov     dword [r9 + rdi*4], esi
    inc     edi
    mov     dword [r8 + rdx*4], edi
    mov     edi, dword [r8 + rsi*4]
    mov     dword [r9 + rdi*4], edx
    inc     edi
    mov     dword [r8 + rsi*4], edi
    inc     ecx
    jmp     .fill

.bfs_setup:
    mov     rdi, rbp                ; start 数组
    lea     r14, [rel sc_adj]       ; adj 数组
    mov     r15d, 0x7fffffff        ; 最优环长
    xor     r10d, r10d              ; 起点 s

.source:
    cmp     r10d, r12d
    jge     .finish

    ; dist[] = -1
    lea     r8, [rel sc_dist]
    xor     eax, eax
.init_dist:
    cmp     eax, r12d
    jge     .set_source
    mov     dword [r8 + rax*4], -1
    inc     eax
    jmp     .init_dist

.set_source:
    lea     r9, [rel sc_par]
    mov     dword [r8 + r10*4], 0
    mov     dword [r9 + r10*4], -1
    lea     r11, [rel sc_queue]
    mov     dword [r11], r10d
    xor     ebx, ebx                ; head
    mov     ebp, 1                  ; tail

.while:
    cmp     ebx, ebp
    jge     .next_source
    mov     edx, dword [r11 + rbx*4] ; u
    inc     ebx
    mov     ecx, dword [rdi + rdx*4] ; p = start[u]
    mov     esi, dword [rdi + rdx*4 + 4] ; end

.adj:
    cmp     ecx, esi
    jge     .while
    mov     r13d, dword [r14 + rcx*4] ; v
    inc     ecx
    cmp     dword [r8 + r13*4], -1
    jne     .visited
    mov     eax, dword [r8 + rdx*4]
    inc     eax
    mov     dword [r8 + r13*4], eax
    mov     dword [r9 + r13*4], edx
    mov     dword [r11 + rbp*4], r13d
    inc     ebp
    jmp     .adj
.visited:
    cmp     r13d, dword [r9 + rdx*4]
    je      .adj
    mov     eax, dword [r8 + rdx*4]
    add     eax, dword [r8 + r13*4]
    inc     eax
    cmp     eax, r15d
    jge     .adj
    mov     r15d, eax
    jmp     .adj

.next_source:
    inc     r10d
    jmp     .source

.finish:
    cmp     r15d, 0x7fffffff
    je      .no_cycle
    mov     eax, r15d
    jmp     .ret
.no_cycle:
    mov     eax, -1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
