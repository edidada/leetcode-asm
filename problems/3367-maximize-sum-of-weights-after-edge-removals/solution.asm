; LeetCode 3367. Maximize Sum of Weights after Edge Removals
; long long maximizeSumOfWeights(int **edges, int edgesSize,
;                                int *edgesColSize, long long k)
; 树形 DP。对结点 u：
;   dp0[u] = 不保留父边时，子树内最大权值和（u 最多保留 k 条子边）
;   dp1[u] = 保留父边时，子树内最大权值和（u 最多保留 k-1 条子边）
; 先令所有子边断开，累加 dp0[child]；保留子边 (u,v,w) 的额外收益为
; w + dp1[v] - dp0[v]。取收益最大的前 k（或 k-1）条正值即可。
;
; System V AMD64 ABI: rdi = edges, esi = edgesSize, rdx = edgesColSize,
;                     rcx = k

default rel

section .bss
align 4
gw_head:
    resd 100005
gw_to:
    resd 200010
gw_nxt:
    resd 200010
gw_wt:
    resd 200010
gw_parent:
    resd 100005
gw_order:
    resd 100005
gw_queue:
    resd 100005
align 8
gw_dp0:
    resq 100005
gw_dp1:
    resq 100005
gw_gains:
    resq 100005

section .text
global maximizeSumOfWeights
maximizeSumOfWeights:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     r12d, esi
    inc     r12d                    ; n = edgesSize + 1
    mov     r13, rdi                ; edges
    mov     r14, rcx                ; k

    ; head 初始化为 -1
    lea     rdi, [rel gw_head]
    mov     eax, -1
    mov     ecx, r12d
    rep stosd

    ; 清空 DP / 收益缓冲区
    lea     rdi, [rel gw_dp0]
    xor     eax, eax
    mov     ecx, 100005
    rep stosq
    lea     rdi, [rel gw_dp1]
    mov     ecx, 100005
    rep stosq
    lea     rdi, [rel gw_gains]
    mov     ecx, 100005
    rep stosq

    ; 建邻接表
    xor     r8d, r8d
    mov     r9d, r12d
    dec     r9d                     ; edgesSize
.build:
    cmp     r8d, r9d
    jge     .build_done
    mov     rax, qword [r13 + r8*8]
    mov     edx, dword [rax]        ; u
    mov     ebx, dword [rax + 4]    ; v
    mov     r10d, dword [rax + 8]   ; w
    lea     eax, [r8 + r8]          ; idx1 = 2e

    lea     rdi, [rel gw_to]
    mov     dword [rdi + rax*4], ebx
    lea     rdi, [rel gw_wt]
    mov     dword [rdi + rax*4], r10d
    lea     rdi, [rel gw_head]
    mov     ecx, dword [rdi + rdx*4]
    lea     rsi, [rel gw_nxt]
    mov     dword [rsi + rax*4], ecx
    mov     dword [rdi + rdx*4], eax

    inc     eax
    lea     rdi, [rel gw_to]
    mov     dword [rdi + rax*4], edx
    lea     rdi, [rel gw_wt]
    mov     dword [rdi + rax*4], r10d
    lea     rdi, [rel gw_head]
    mov     ecx, dword [rdi + rbx*4]
    lea     rsi, [rel gw_nxt]
    mov     dword [rsi + rax*4], ecx
    mov     dword [rdi + rbx*4], eax

    inc     r8d
    jmp     .build
.build_done:

    ; BFS 得到从根 0 开始的顺序
    lea     rdi, [rel gw_parent]
    mov     dword [rdi], -1
    lea     rsi, [rel gw_queue]
    mov     dword [rsi], 0
    xor     r8d, r8d                ; head
    mov     r9d, 1                  ; tail
    xor     r10d, r10d              ; order count
.bfs:
    cmp     r8d, r9d
    jge     .bfs_done
    mov     eax, dword [rsi + r8*4]
    inc     r8d
    lea     rdi, [rel gw_order]
    mov     dword [rdi + r10*4], eax
    inc     r10d

    lea     r11, [rel gw_head]
    mov     ecx, dword [r11 + rax*4]
.nbr:
    cmp     ecx, -1
    je      .bfs
    lea     rdi, [rel gw_to]
    mov     edx, dword [rdi + rcx*4]
    lea     rdi, [rel gw_parent]
    cmp     edx, dword [rdi + rax*4]
    je      .nbr_next
    mov     dword [rdi + rdx*4], eax
    mov     dword [rsi + r9*4], edx
    inc     r9d
.nbr_next:
    lea     rdi, [rel gw_nxt]
    mov     ecx, dword [rdi + rcx*4]
    jmp     .nbr
.bfs_done:
    mov     r15d, r10d              ; orderCount

    ; 按逆序处理每个结点
    mov     dword [rsp], r15d       ; oi
.proc:
    dec     dword [rsp]
    cmp     dword [rsp], 0
    jl      .proc_done
    mov     ecx, dword [rsp]
    lea     rdi, [rel gw_order]
    mov     eax, dword [rdi + rcx*4]
    mov     dword [rsp + 24], eax   ; u

    mov     qword [rsp + 8], 0      ; base
    mov     dword [rsp + 16], 0     ; gain count

    lea     rdi, [rel gw_head]
    mov     ecx, dword [rdi + rax*4]
.pedge:
    cmp     ecx, -1
    je      .pedged
    lea     rdi, [rel gw_to]
    mov     edx, dword [rdi + rcx*4] ; v
    lea     rdi, [rel gw_parent]
    mov     esi, dword [rsp + 24]
    cmp     edx, dword [rdi + rsi*4]
    je      .pnext

    ; base += dp0[v]
    lea     rdi, [rel gw_dp0]
    mov     r8, qword [rdi + rdx*8]
    add     qword [rsp + 8], r8

    ; gain = w + dp1[v] - dp0[v]
    lea     rdi, [rel gw_wt]
    movsxd  r9, dword [rdi + rcx*4]
    lea     rdi, [rel gw_dp1]
    add     r9, qword [rdi + rdx*8]
    lea     rdi, [rel gw_dp0]
    sub     r9, qword [rdi + rdx*8]
    test    r9, r9
    jle     .pnext
    mov     r10d, dword [rsp + 16]
    lea     rdi, [rel gw_gains]
    mov     qword [rdi + r10*8], r9
    inc     r10d
    mov     dword [rsp + 16], r10d

.pnext:
    lea     rdi, [rel gw_nxt]
    mov     ecx, dword [rdi + rcx*4]
    jmp     .pedge
.pedged:

    lea     rdi, [rel gw_gains]
    mov     esi, dword [rsp + 16]
    call    sort_q

    ; dp0[u] = base + 前 k 大收益之和
    mov     rax, qword [rsp + 8]
    mov     ecx, dword [rsp + 16]
    mov     r8, r14
    cmp     r8, rcx
    jle     .k0_ok
    mov     r8, rcx
.k0_ok:
    mov     rdx, rcx
    sub     rdx, r8
    lea     rdi, [rel gw_gains]
.sum0:
    cmp     rcx, rdx
    jle     .sum0_done
    dec     rcx
    add     rax, qword [rdi + rcx*8]
    jmp     .sum0
.sum0_done:
    lea     rdi, [rel gw_dp0]
    mov     ecx, dword [rsp + 24]
    mov     qword [rdi + rcx*8], rax

    ; dp1[u] = base + 前 k-1 大收益之和
    mov     rax, qword [rsp + 8]
    mov     ecx, dword [rsp + 16]
    mov     r8, r14
    dec     r8
    jns     .k1_pos
    xor     r8d, r8d
.k1_pos:
    cmp     r8, rcx
    jle     .k1_ok
    mov     r8, rcx
.k1_ok:
    mov     rdx, rcx
    sub     rdx, r8
    lea     rdi, [rel gw_gains]
.sum1:
    cmp     rcx, rdx
    jle     .sum1_done
    dec     rcx
    add     rax, qword [rdi + rcx*8]
    jmp     .sum1
.sum1_done:
    lea     rdi, [rel gw_dp1]
    mov     ecx, dword [rsp + 24]
    mov     qword [rdi + rcx*8], rax
    jmp     .proc

.proc_done:
    lea     rdi, [rel gw_dp0]
    mov     rax, qword [rdi]

    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void sort_q(long long *a, int n)：升序堆排序
sort_q:
    push    rbx
    push    r12
    push    r13
    mov     r12, rdi
    mov     r13d, esi
    cmp     r13d, 2
    jl      .ret

    mov     ebx, r13d
    shr     ebx, 1
    dec     ebx
.build:
    cmp     ebx, 0
    jl      .build_done
    mov     rdi, r12
    mov     esi, ebx
    mov     edx, r13d
    call    sift_q
    dec     ebx
    jmp     .build
.build_done:
    mov     ebx, r13d
    dec     ebx
.extract:
    cmp     ebx, 0
    jle     .ret
    mov     rax, qword [r12]
    mov     rcx, qword [r12 + rbx*8]
    mov     qword [r12], rcx
    mov     qword [r12 + rbx*8], rax
    mov     rdi, r12
    xor     esi, esi
    mov     edx, ebx
    call    sift_q
    dec     ebx
    jmp     .extract
.ret:
    pop     r13
    pop     r12
    pop     rbx
    ret

; void sift_q(long long *a, int start, int end)：end 为开区间
sift_q:
    mov     eax, esi
    mov     r8, qword [rdi + rax*8]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10, qword [rdi + rcx*8]
    mov     r11, qword [rdi + r9*8]
    cmp     r11, r10
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9, qword [rdi + rcx*8]
    cmp     r8, r9
    jge     .place
    mov     qword [rdi + rax*8], r9
    mov     eax, ecx
    jmp     .loop
.place:
    mov     qword [rdi + rax*8], r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
