; LeetCode 3593. Minimum Increments to Equalize Leaf Paths
; int minIncrease(int n, int **edges, int edgesSize, int *edgesColSize,
;                 int *cost, int costSize)
; 自底向上树形 DP。down[u] 表示从 u 到其子树中叶子的最大路径和（含 u）。
; 对每个节点，若某个孩子的 down 小于最大值，则只需把这个孩子的 cost
; 提高一次（提高一个节点即可抬高该子树所有路径），答案加一。
;
; System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize,
;                     rcx = edgesColSize, r8 = cost, r9 = costSize

default rel

section .bss
align 4
inc_head:
    resd 100005
inc_to:
    resd 200005
inc_next:
    resd 200005
inc_parent:
    resd 100005
inc_order:
    resd 100005
align 8
inc_down:
    resq 100005

section .text
global minIncrease
minIncrease:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     r13d, edi                ; n
    mov     r12, rsi                 ; edges
    mov     r15d, edx                ; edgesSize
    mov     r14, r8                  ; cost

    lea     rbx, [rel inc_head]
    xor     ecx, ecx
.init_head:
    cmp     ecx, r13d
    jge     .build
    mov     dword [rbx + rcx*4], -1
    inc     ecx
    jmp     .init_head

.build:
    lea     r8, [rel inc_to]
    lea     r9, [rel inc_next]
    xor     ecx, ecx
.edge:
    cmp     ecx, r15d
    jge     .bfs_init
    mov     rax, qword [r12 + rcx*8]
    mov     edx, dword [rax]         ; u
    mov     eax, dword [rax + 4]     ; v
    lea     r10d, [rcx + rcx]
    lea     r11d, [r10 + 1]

    mov     dword [r8 + r10*4], eax
    mov     esi, dword [rbx + rdx*4]
    mov     dword [r9 + r10*4], esi
    mov     dword [rbx + rdx*4], r10d

    mov     dword [r8 + r11*4], edx
    mov     esi, dword [rbx + rax*4]
    mov     dword [r9 + r11*4], esi
    mov     dword [rbx + rax*4], r11d

    inc     ecx
    jmp     .edge

.bfs_init:
    lea     r10, [rel inc_parent]
    lea     r11, [rel inc_order]
    mov     dword [r10], -1
    mov     dword [r11], 0
    mov     dword [rsp + 0], 0       ; head
    mov     dword [rsp + 4], 1       ; tail

.bfs:
    mov     eax, dword [rsp + 0]
    cmp     eax, dword [rsp + 4]
    jge     .bfs_done
    mov     ecx, dword [r11 + rax*4] ; u
    inc     eax
    mov     dword [rsp + 0], eax

    mov     edx, dword [rbx + rcx*4] ; ei
.adj:
    cmp     edx, -1
    je      .bfs
    mov     esi, dword [r8 + rdx*4]  ; v
    cmp     esi, dword [r10 + rcx*4]
    je      .adj_next
    mov     dword [r10 + rsi*4], ecx
    mov     eax, dword [rsp + 4]
    mov     dword [r11 + rax*4], esi
    inc     eax
    mov     dword [rsp + 4], eax
.adj_next:
    mov     edx, dword [r9 + rdx*4]
    jmp     .adj

.bfs_done:
    lea     rbp, [rel inc_down]
    xor     r15d, r15d               ; 答案
    mov     eax, dword [rsp + 4]
    dec     eax
    mov     dword [rsp + 32], eax    ; 逆序下标

.node:
    cmp     dword [rsp + 32], 0
    jl      .done
    mov     ecx, dword [rsp + 32]
    mov     edx, dword [r11 + rcx*4] ; u
    mov     dword [rsp + 8], edx

    mov     dword [rsp + 24], 0      ; 孩子数量
    mov     dword [rsp + 28], 0      ; 等于最大值的数量
    mov     qword [rsp + 16], 0      ; 最大孩子 down

    mov     eax, dword [rbx + rdx*4]
    mov     dword [rsp + 12], eax    ; ei
.scan:
    mov     eax, dword [rsp + 12]
    cmp     eax, -1
    je      .scan_done
    mov     esi, dword [r8 + rax*4]  ; v
    cmp     esi, dword [r10 + rdx*4]
    je      .next_e

    inc     dword [rsp + 24]
    mov     rdi, qword [rbp + rsi*8]
    cmp     rdi, qword [rsp + 16]
    jle     .not_bigger
    mov     qword [rsp + 16], rdi
    mov     dword [rsp + 28], 1
    jmp     .next_e
.not_bigger:
    jne     .next_e
    inc     dword [rsp + 28]

.next_e:
    mov     eax, dword [rsp + 12]
    mov     eax, dword [r9 + rax*4]
    mov     dword [rsp + 12], eax
    jmp     .scan

.scan_done:
    mov     eax, dword [rsp + 24]
    sub     eax, dword [rsp + 28]
    add     r15d, eax                ; 需要提高的孩子数

    movsxd  rax, dword [r14 + rdx*4]
    add     rax, qword [rsp + 16]
    mov     qword [rbp + rdx*8], rax

    dec     dword [rsp + 32]
    jmp     .node

.done:
    mov     eax, r15d
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
