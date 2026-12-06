; LeetCode 2316. Count Unreachable Pairs of Nodes in an Undirected Graph
; long long countPairs(int n, int **edges, int edgesSize, int *edgesColSize)
; 用并查集维护连通分量。统计每个分量的大小后，
; 依次处理各分量：若当前分量大小为 s、剩余未处理节点数为 rest，
; 则它与其余分量组成的不可达点对数为 s * (rest - s)。
;
; System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize,
;                     rcx = edgesColSize, 返回值 rax

default rel

section .bss
align 4
dsu_parent:
    resd 100001
align 4
dsu_size:
    resd 100001

section .text
global countPairs
countPairs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi                   ; n
    mov     r13, rsi                    ; edges
    mov     r14d, edx                   ; edgesSize
    lea     rbx, [rel dsu_parent]
    lea     r15, [rel dsu_size]

    xor     ecx, ecx
.init:
    cmp     ecx, r12d
    jge     .init_done
    mov     dword [rbx + rcx*4], ecx
    mov     dword [r15 + rcx*4], 1
    inc     ecx
    jmp     .init

.init_done:
    xor     r8d, r8d                    ; 边的下标
.edge_loop:
    cmp     r8d, r14d
    jge     .compute

    mov     rax, qword [r13 + r8*8]
    mov     edi, dword [rax]            ; u
    mov     esi, dword [rax + 4]        ; v

    call    dsu_find
    mov     r9d, eax                    ; root(u)
    mov     edi, esi
    call    dsu_find
    mov     r10d, eax                   ; root(v)

    cmp     r9d, r10d
    je      .edge_next

    mov     eax, dword [r15 + r9*4]     ; size(root u)
    mov     edx, dword [r15 + r10*4]    ; size(root v)
    cmp     eax, edx
    jge     .u_bigger

    ; 把 u 合并到 v
    mov     dword [rbx + r9*4], r10d
    add     dword [r15 + r10*4], eax
    jmp     .edge_next

.u_bigger:
    ; 把 v 合并到 u
    mov     dword [rbx + r10*4], r9d
    add     dword [r15 + r9*4], edx

.edge_next:
    inc     r8d
    jmp     .edge_loop

.compute:
    mov     rsi, r12                    ; 剩余节点数
    xor     r9, r9                      ; 不可达点对数
    xor     ecx, ecx
.comp_loop:
    cmp     ecx, r12d
    jge     .finish
    cmp     dword [rbx + rcx*4], ecx
    jne     .comp_next
    movsxd  rax, dword [r15 + rcx*4]    ; 分量大小
    mov     rdx, rsi
    sub     rdx, rax
    imul    rdx, rax
    add     r9, rdx
    sub     rsi, rax
.comp_next:
    inc     ecx
    jmp     .comp_loop

.finish:
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; dsu_find: edi = 节点, 返回 eax = 根
; 只破坏 eax, rdx；保留其它寄存器
dsu_find:
    mov     eax, edi
    lea     rdx, [rel dsu_parent]
.find_loop:
    cmp     dword [rdx + rax*4], eax
    je      .find_done
    mov     eax, dword [rdx + rax*4]
    jmp     .find_loop
.find_done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
