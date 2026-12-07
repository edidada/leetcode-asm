; LeetCode 2685. Count the Number of Complete Components
; int countCompleteComponents(int n, int **edges, int edgesSize,
;                            int *edgesColSize)
; 并查集合并后统计每个连通分量的顶点数与边数；
; 完全分量满足 edges == v * (v - 1) / 2。
;
; System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize, rcx = edgesColSize

default rel

section .bss
align 4
cc_parent: resd 4096
cc_vcnt:   resd 4096
cc_ecnt:   resd 4096

section .text
global countCompleteComponents
countCompleteComponents:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; n
    mov     r13, rsi                ; edges
    mov     r14d, edx               ; edgesSize
    lea     rbx, [rel cc_parent]
    lea     rbp, [rel cc_vcnt]
    lea     r15, [rel cc_ecnt]

    ; 初始化
    xor     eax, eax
.init:
    cmp     eax, r12d
    jge     .union_setup
    mov     dword [rbx + rax*4], eax
    inc     eax
    jmp     .init

.union_setup:
    xor     r8d, r8d                ; 边下标
.union:
    cmp     r8d, r14d
    jge     .count_edges_setup
    mov     rax, qword [r13 + r8*8]
    mov     edi, dword [rax]        ; u
    mov     esi, dword [rax + 4]    ; v

    mov     eax, edi
    call    cc_find
    mov     r9d, eax                ; ru
    mov     eax, esi
    call    cc_find
    cmp     r9d, eax
    je      .next_union
    mov     dword [rbx + rax*4], r9d
.next_union:
    inc     r8d
    jmp     .union

.count_edges_setup:
    xor     eax, eax
.zero_e:
    cmp     eax, r12d
    jge     .count_edges
    mov     dword [r15 + rax*4], 0
    inc     eax
    jmp     .zero_e

.count_edges:
    xor     r8d, r8d
.edge_loop:
    cmp     r8d, r14d
    jge     .count_v_setup
    mov     rax, qword [r13 + r8*8]
    mov     eax, dword [rax]        ; u
    call    cc_find
    inc     dword [r15 + rax*4]
    inc     r8d
    jmp     .edge_loop

.count_v_setup:
    xor     eax, eax
.zero_v:
    cmp     eax, r12d
    jge     .count_v
    mov     dword [rbp + rax*4], 0
    inc     eax
    jmp     .zero_v

.count_v:
    xor     r8d, r8d
.vertex_loop:
    cmp     r8d, r12d
    jge     .answer
    mov     eax, r8d
    call    cc_find
    inc     dword [rbp + rax*4]
    inc     r8d
    jmp     .vertex_loop

.answer:
    xor     r9d, r9d                ; 完全分量个数
    xor     r8d, r8d
.root_loop:
    cmp     r8d, r12d
    jge     .done
    cmp     dword [rbx + r8*4], r8d
    jne     .next_root
    mov     eax, dword [rbp + r8*4] ; 顶点数 v
    mov     ecx, dword [r15 + r8*4] ; 边数 e
    lea     edx, [rax - 1]
    imul    edx, eax                ; v * (v - 1)
    shl     ecx, 1                  ; 2e
    cmp     ecx, edx
    jne     .next_root
    inc     r9d
.next_root:
    inc     r8d
    jmp     .root_loop

.done:
    mov     eax, r9d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; int cc_find(int x)：入参 eax，返回根；路径减半
cc_find:
    mov     ecx, dword [rbx + rax*4]
    cmp     ecx, eax
    je      .ret
    mov     edx, dword [rbx + rcx*4]
    mov     dword [rbx + rax*4], edx
    mov     eax, edx
    jmp     cc_find
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
