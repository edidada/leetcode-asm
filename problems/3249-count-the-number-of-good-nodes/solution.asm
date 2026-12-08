; LeetCode 3249. Count the Number of Good Nodes
; int countGoodNodes(int **edges, int edgesSize, int *edgesColSize)
; 树有 n = edgesSize + 1 个节点。先建邻接表，用迭代 DFS 求先序，
; 再逆序计算子树大小；若某节点所有孩子的子树大小都相等，它就是好节点。
;
; System V AMD64 ABI: rdi = edges, esi = edgesSize

default rel

section .bss
align 4
t_head:
    resd 100005
t_to:
    resd 200010
t_next:
    resd 200010
t_parent:
    resd 100005
t_size:
    resd 100005
t_order:
    resd 100005
t_stack:
    resd 100005

section .text
global countGoodNodes
countGoodNodes:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; edges
    mov     r13d, esi               ; edgesSize
    mov     r14d, r13d
    inc     r14d                    ; n = edgesSize + 1

    ; head[] = -1
    lea     rdi, [rel t_head]
    xor     ecx, ecx
.clear_head:
    cmp     ecx, r14d
    jge     .head_done
    mov     dword [rdi + rcx*4], -1
    inc     ecx
    jmp     .clear_head
.head_done:

    ; 建双向边
    xor     ebx, ebx                ; edge count
    xor     ebp, ebp                ; k
.add_edges:
    cmp     ebp, r13d
    jge     .add_done
    mov     rax, [r12 + rbp*8]
    mov     r8d, dword [rax]        ; u
    mov     r9d, dword [rax + 4]    ; v
    lea     rdi, [rel t_to]
    mov     dword [rdi + rbx*4], r9d
    lea     rdi, [rel t_next]
    lea     r10, [rel t_head]
    mov     r11d, dword [r10 + r8*4]
    mov     dword [rdi + rbx*4], r11d
    mov     dword [r10 + r8*4], ebx
    inc     ebx
    lea     rdi, [rel t_to]
    mov     dword [rdi + rbx*4], r8d
    lea     rdi, [rel t_next]
    mov     r11d, dword [r10 + r9*4]
    mov     dword [rdi + rbx*4], r11d
    mov     dword [r10 + r9*4], ebx
    inc     ebx
    inc     ebp
    jmp     .add_edges
.add_done:

    ; 迭代 DFS 得到先序
    lea     rdi, [rel t_head]
    lea     rsi, [rel t_to]
    lea     rbp, [rel t_next]
    lea     r9, [rel t_stack]
    mov     dword [r9], 0
    mov     r10d, 1                 ; stack top
    lea     r11, [rel t_order]
    xor     ebx, ebx                ; order count
    lea     r8, [rel t_parent]
    mov     dword [r8], -1          ; parent[0] = -1
.dfs:
    test    r10d, r10d
    jz      .dfs_done
    dec     r10d
    mov     eax, dword [r9 + r10*4]
    mov     dword [r11 + rbx*4], eax
    inc     ebx
    mov     r15d, dword [r8 + rax*4]    ; parent[u]
    mov     ecx, dword [rdi + rax*4]    ; first edge
.neigh:
    cmp     ecx, -1
    je      .dfs
    mov     edx, dword [rsi + rcx*4]    ; w
    cmp     edx, r15d
    je      .skip
    mov     dword [r8 + rdx*4], eax
    mov     dword [r9 + r10*4], edx
    inc     r10d
.skip:
    mov     ecx, dword [rbp + rcx*4]
    jmp     .neigh
.dfs_done:

    ; 逆序计算子树大小并统计好节点
    mov     eax, ebx
    dec     eax                     ; order index
    xor     r15d, r15d              ; good count
    lea     r12, [rel t_parent]
    lea     rbx, [rel t_size]
.proc:
    test    eax, eax
    js      .proc_done
    mov     edx, dword [r11 + rax*4]    ; u
    mov     ecx, dword [rdi + rdx*4]    ; first edge
    mov     r8d, 1                  ; total size
    mov     r9d, -1                 ; first child size
    mov     r10d, 1                 ; ok flag
    mov     r14d, dword [r12 + rdx*4]   ; parent[u]
.child:
    cmp     ecx, -1
    je      .child_done
    mov     r13d, dword [rsi + rcx*4]   ; w
    cmp     r13d, r14d
    je      .child_next
    mov     r13d, dword [rbx + r13*4]   ; size[w]
    add     r8d, r13d
    cmp     r9d, -1
    jne     .cmp_first
    mov     r9d, r13d
    jmp     .child_next
.cmp_first:
    cmp     r9d, r13d
    je      .child_next
    xor     r10d, r10d
.child_next:
    mov     ecx, dword [rbp + rcx*4]
    jmp     .child
.child_done:
    mov     dword [rbx + rdx*4], r8d
    test    r10d, r10d
    jz      .not_good
    inc     r15d
.not_good:
    dec     eax
    jmp     .proc
.proc_done:
    mov     eax, r15d

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
