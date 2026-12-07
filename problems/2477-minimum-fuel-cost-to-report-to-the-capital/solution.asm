; LeetCode 2477. Minimum Fuel Cost to Report to the Capital
; long long minimumFuelCost(int **roads, int roadsSize,
;                          int *roadsColSize, int seats)
; 以 0 号城市为根建树。BFS 求出父节点与遍历顺序，再逆序计算子树大小：
; 对每个非根节点 u，贡献 ceil(size[u] / seats) 升油。
;
; System V AMD64 ABI:
;   rdi = roads, esi = roadsSize, rdx = roadsColSize, ecx = seats

default rel

section .bss
align 4
mfc_head:
    resd 100005
mfc_to:
    resd 200010
mfc_next:
    resd 200010
mfc_parent:
    resd 100005
mfc_order:
    resd 100005
mfc_size:
    resd 100005

section .text
global minimumFuelCost
minimumFuelCost:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, ecx               ; seats
    mov     r14d, esi
    inc     r14d                    ; n = roadsSize + 1
    lea     rbx, [rel mfc_head]
    lea     rbp, [rel mfc_to]
    lea     r15, [rel mfc_next]
    lea     r10, [rel mfc_parent]
    lea     r11, [rel mfc_order]
    mov     rdx, rdi                ; roads

    ; 邻接表头初始化为 -1
    mov     rdi, rbx
    mov     ecx, r14d
    mov     eax, -1
    rep     stosd

    ; 建无向图
    xor     r8d, r8d
.build:
    cmp     r8d, esi
    jge     .built
    mov     rax, qword [rdx + r8*8]
    mov     edi, dword [rax]
    mov     ecx, dword [rax + 4]
    lea     eax, [r8 + r8]
    mov     dword [rbp + rax*4], ecx
    mov     r9d, dword [rbx + rdi*4]
    mov     dword [r15 + rax*4], r9d
    mov     dword [rbx + rdi*4], eax
    inc     eax
    mov     dword [rbp + rax*4], edi
    mov     r9d, dword [rbx + rcx*4]
    mov     dword [r15 + rax*4], r9d
    mov     dword [rbx + rcx*4], eax
    inc     r8d
    jmp     .build

.built:
    mov     dword [r10], -1
    mov     dword [r11], 0
    xor     r8d, r8d                ; BFS head
    mov     r9d, 1                  ; BFS tail

.bfs:
    cmp     r8d, r9d
    jge     .bfs_done
    mov     eax, dword [r11 + r8*4]
    inc     r8d
    mov     ecx, dword [rbx + rax*4]
.edge:
    cmp     ecx, -1
    je      .bfs
    mov     edi, dword [rbp + rcx*4]
    cmp     edi, dword [r10 + rax*4]
    je      .edge_next
    mov     dword [r10 + rdi*4], eax
    mov     dword [r11 + r9*4], edi
    inc     r9d
.edge_next:
    mov     ecx, dword [r15 + rcx*4]
    jmp     .edge

.bfs_done:
    lea     rdi, [rel mfc_size]
    mov     ecx, r14d
    mov     eax, 1
    rep     stosd
    lea     rdi, [rel mfc_size]
    xor     r13d, r13d              ; fuel (long long)
    dec     r9d                     ; 从最后一个节点开始

.rev:
    test    r9d, r9d
    jle     .done
    mov     r8d, dword [r11 + r9*4]
    mov     ecx, dword [rdi + r8*4]
    mov     eax, ecx
    add     eax, r12d
    dec     eax
    xor     edx, edx
    div     r12d
    add     r13, rax
    mov     edx, dword [r10 + r8*4]
    mov     eax, dword [rdi + rdx*4]
    add     eax, ecx
    mov     dword [rdi + rdx*4], eax
    dec     r9d
    jmp     .rev

.done:
    mov     rax, r13
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
