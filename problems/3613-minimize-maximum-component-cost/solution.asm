; LeetCode 3613. Minimize Maximum Component Cost
; int minCost(int n, int **edges, int edgesSize, int *edgesColSize, int k)
; 按边权从小到大加入并查集：当连通分量数 <= k 时，当前边的权重就是答案。
; 因为所有更小的边都已尽量加入，而剩余更大的边可以全部删除。
;
; System V AMD64 ABI: rdi = n, rsi = edges, edx = edgesSize,
;                     rcx = edgesColSize, r8d = k

default rel

section .bss
align 8
ord:    resd 100005
parent: resd 50005
rank:   resd 50005

section .text
; 以边权为关键字的下沉操作
; rdi = ord, rdx = edges, esi = root, ecx = size
sift_idx:
    mov     r8d, esi
.loop:
    lea     r9d, [r8 + r8 + 1]
    cmp     r9d, ecx
    jge     .done
    mov     r10d, r9d
    inc     r10d
    cmp     r10d, ecx
    jge     .cmp
    mov     eax, [rdi + r9*4]
    mov     rax, [rdx + rax*8]
    mov     esi, [rax + 8]
    mov     eax, [rdi + r10*4]
    mov     rax, [rdx + rax*8]
    mov     r11d, [rax + 8]
    cmp     esi, r11d
    jge     .cmp
    mov     r9d, r10d
.cmp:
    mov     eax, [rdi + r9*4]
    mov     rax, [rdx + rax*8]
    mov     esi, [rax + 8]
    mov     eax, [rdi + r8*4]
    mov     rax, [rdx + rax*8]
    mov     r11d, [rax + 8]
    cmp     r11d, esi
    jge     .done
    mov     eax, [rdi + r8*4]
    mov     r10d, [rdi + r9*4]
    mov     [rdi + r8*4], r10d
    mov     [rdi + r9*4], eax
    mov     r8d, r9d
    jmp     .loop
.done:
    ret

; edi = 结点，返回 eax = 根
dsu_find:
    mov     eax, edi
.f:
    mov     edx, [rbx + rax*4]
    cmp     edx, eax
    je      .done
    mov     eax, edx
    jmp     .f
.done:
    ret

global minCost
minCost:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12d, edi               ; n
    mov     r13, rsi                ; edges
    mov     r14d, edx               ; m
    mov     [rsp], r8d              ; k
    lea     rbp, [rel ord]
    lea     rbx, [rel parent]

    cmp     r8d, r12d
    jl      .run
    xor     eax, eax
    jmp     .ret

.run:
    ; ord[i] = i
    xor     ecx, ecx
.ord_init:
    cmp     ecx, r14d
    jge     .ord_done
    mov     [rbp + rcx*4], ecx
    inc     ecx
    jmp     .ord_init
.ord_done:

    ; 堆排序（升序）
    mov     r15d, r14d
    shr     r15d, 1
    dec     r15d
.build:
    test    r15d, r15d
    js      .extract_prep
    mov     esi, r15d
    mov     ecx, r14d
    mov     rdi, rbp
    mov     rdx, r13
    call    sift_idx
    dec     r15d
    jmp     .build
.extract_prep:
    mov     r15d, r14d
    dec     r15d
.extract:
    test    r15d, r15d
    jle     .sorted
    mov     eax, [rbp]
    mov     ecx, [rbp + r15*4]
    mov     [rbp], ecx
    mov     [rbp + r15*4], eax
    xor     esi, esi
    mov     ecx, r15d
    mov     rdi, rbp
    mov     rdx, r13
    call    sift_idx
    dec     r15d
    jmp     .extract
.sorted:

    mov     r15d, [rsp]             ; k

    ; 并查集初始化
    xor     ecx, ecx
.init:
    cmp     ecx, r12d
    jge     .init_done
    mov     [rbx + rcx*4], ecx
    lea     rax, [rel rank]
    mov     dword [rax + rcx*4], 0
    inc     ecx
    jmp     .init
.init_done:
    mov     eax, r12d
    mov     [rsp + 8], eax          ; 连通分量数
    xor     r8d, r8d                ; 排序后位置

.edge_loop:
    cmp     r8d, r14d
    jge     .no_answer
    mov     eax, [rbp + r8*4]
    mov     rax, [r13 + rax*8]
    mov     r9d, [rax]              ; u
    mov     r10d, [rax + 4]         ; v
    mov     r11d, [rax + 8]         ; w

    mov     edi, r9d
    call    dsu_find
    mov     r9d, eax
    mov     edi, r10d
    call    dsu_find
    mov     r10d, eax

    cmp     r9d, r10d
    je      .next_edge

    lea     rax, [rel rank]
    mov     edx, [rax + r9*4]
    cmp     edx, [rax + r10*4]
    jge     .no_swap
    xchg    r9d, r10d
.no_swap:
    mov     [rbx + r10*4], r9d
    lea     rax, [rel rank]
    mov     edx, [rax + r9*4]
    cmp     edx, [rax + r10*4]
    jne     .merged
    inc     edx
    mov     [rax + r9*4], edx
.merged:
    mov     eax, [rsp + 8]
    dec     eax
    mov     [rsp + 8], eax
    cmp     eax, r15d
    jle     .answer
.next_edge:
    inc     r8d
    jmp     .edge_loop

.answer:
    mov     eax, r11d
    jmp     .ret
.no_answer:
    xor     eax, eax

.ret:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
