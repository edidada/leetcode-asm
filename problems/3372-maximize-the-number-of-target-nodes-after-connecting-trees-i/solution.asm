; LeetCode 3372. Maximize the Number of Target Nodes After Connecting Trees I
; int *maxTargetNodes(int **edges1, int edges1Size, int *edges1ColSize,
;                     int **edges2, int edges2Size, int *edges2ColSize,
;                     int k, int *returnSize)
; 连接两棵树后，树 1 中结点 i 的目标数为：
;   树 1 中距 i 不超过 k 的结点数
; + 树 2 中距某个连接点不超过 k-1 的结点数的最大值
; 分别用 BFS 统计距离即可。
;
; System V AMD64 ABI: 前 6 个参数在寄存器，k 与 returnSize 在栈上

default rel

section .bss
align 4
nt_head1:
    resd 1005
nt_to1:
    resd 2005
nt_nxt1:
    resd 2005
nt_head2:
    resd 1005
nt_to2:
    resd 2005
nt_nxt2:
    resd 2005
nt_dist:
    resd 1005
nt_queue:
    resd 1005
nt_res:
    resd 1005

section .text
global maxTargetNodes
maxTargetNodes:
    mov     eax, dword [rsp + 8]    ; k
    mov     r11, qword [rsp + 16]   ; returnSize

    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12, rdi                ; edges1
    mov     r13d, esi
    inc     r13d                    ; n1
    mov     r14, rcx                ; edges2
    mov     r15d, r8d
    inc     r15d                    ; n2
    mov     rbp, r11                ; returnSize
    mov     dword [rsp], eax        ; k
    mov     dword [rbp], r13d       ; *returnSize = n1

    ; 建树 2 的邻接表
    mov     rdi, r14
    mov     esi, r15d
    dec     esi
    lea     rdx, [rel nt_head2]
    lea     rcx, [rel nt_to2]
    lea     r8, [rel nt_nxt2]
    call    build_adj

    ; 树 2 中距离不超过 k-1 的结点数最大值
    xor     ebx, ebx
    mov     eax, dword [rsp]
    dec     eax
    js      .max_done
    mov     dword [rsp + 4], eax    ; limit = k - 1
    mov     dword [rsp + 8], 0      ; start
.max_loop:
    mov     eax, dword [rsp + 8]
    cmp     eax, r15d
    jge     .max_done
    lea     rdi, [rel nt_head2]
    lea     rsi, [rel nt_to2]
    lea     rdx, [rel nt_nxt2]
    mov     ecx, eax
    mov     r8d, dword [rsp + 4]
    mov     r9d, r15d
    call    count_nodes
    cmp     eax, ebx
    cmovg   ebx, eax
    inc     dword [rsp + 8]
    jmp     .max_loop
.max_done:

    ; 建树 1 的邻接表
    mov     rdi, r12
    mov     esi, r13d
    dec     esi
    lea     rdx, [rel nt_head1]
    lea     rcx, [rel nt_to1]
    lea     r8, [rel nt_nxt1]
    call    build_adj

    mov     dword [rsp + 8], 0
.ans_loop:
    mov     eax, dword [rsp + 8]
    cmp     eax, r13d
    jge     .ans_done
    lea     rdi, [rel nt_head1]
    lea     rsi, [rel nt_to1]
    lea     rdx, [rel nt_nxt1]
    mov     ecx, eax
    mov     r8d, dword [rsp]
    mov     r9d, r13d
    call    count_nodes
    add     eax, ebx
    lea     rdx, [rel nt_res]
    mov     ecx, dword [rsp + 8]
    mov     dword [rdx + rcx*4], eax
    inc     dword [rsp + 8]
    jmp     .ans_loop
.ans_done:
    lea     rax, [rel nt_res]

    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void build_adj(int **edges, int edgesCount, int *head, int *to, int *nxt)
build_adj:
    push    rbx
    mov     r9, rdx                 ; head
    mov     r10, rcx                ; to
    mov     r11, r8                 ; nxt

    xor     ecx, ecx
.clear:
    mov     dword [r9 + rcx*4], -1
    inc     ecx
    cmp     ecx, esi
    jle     .clear

    xor     ecx, ecx
.build:
    cmp     ecx, esi
    jge     .done
    mov     rax, qword [rdi + rcx*8]
    mov     edx, dword [rax]        ; u
    mov     r8d, dword [rax + 4]    ; v
    lea     eax, [rcx + rcx]

    mov     dword [r10 + rax*4], r8d
    mov     ebx, dword [r9 + rdx*4]
    mov     dword [r11 + rax*4], ebx
    mov     dword [r9 + rdx*4], eax

    inc     eax
    mov     dword [r10 + rax*4], edx
    mov     ebx, dword [r9 + r8*4]
    mov     dword [r11 + rax*4], ebx
    mov     dword [r9 + r8*4], eax
    inc     ecx
    jmp     .build
.done:
    pop     rbx
    ret

; int count_nodes(int *head, int *to, int *nxt, int start, int limit, int n)
count_nodes:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; head
    mov     r13, rsi                ; to
    mov     r14, rdx                ; nxt
    mov     ebx, r9d                ; n
    mov     r15d, r8d               ; limit
    cmp     r15d, 0
    jl      .zero

    mov     r10d, ecx               ; start
    lea     rbp, [rel nt_dist]
    mov     rdi, rbp
    mov     eax, -1
    mov     ecx, ebx
    rep stosd

    lea     rdi, [rel nt_queue]
    mov     dword [rdi], r10d
    mov     dword [rbp + r10*4], 0
    xor     r8d, r8d                ; head index
    mov     r9d, 1                  ; tail
    xor     r10d, r10d              ; count

.loop:
    cmp     r8d, r9d
    jge     .done
    mov     eax, dword [rdi + r8*4]
    inc     r8d
    mov     edx, dword [rbp + rax*4]
    inc     r10d
    cmp     edx, r15d
    jge     .next

    mov     ecx, dword [r12 + rax*4]
.edge:
    cmp     ecx, -1
    je      .next
    mov     esi, dword [r13 + rcx*4]
    cmp     dword [rbp + rsi*4], -1
    jne     .edge_next
    lea     r11d, [rdx + 1]
    mov     dword [rbp + rsi*4], r11d
    mov     dword [rdi + r9*4], esi
    inc     r9d
.edge_next:
    mov     ecx, dword [r14 + rcx*4]
    jmp     .edge
.next:
    jmp     .loop
.done:
    mov     eax, r10d
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
