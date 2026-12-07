; LeetCode 2492. Minimum Score of a Path Between Two Cities
; int minScore(int n, int **roads, int roadsSize, int *roadsColSize)
; 从城市 1 出发 BFS，统计所有与可达节点相连的边权最小值。
; 由于可以沿路径往返，答案就是 1 所在连通分量中的最小边权。
;
; System V AMD64 ABI:
;   edi = n, rsi = roads, edx = roadsSize, rcx = roadsColSize

default rel

section .bss
align 4
mns_head:
    resd 100005
mns_to:
    resd 200010
mns_wt:
    resd 200010
mns_next:
    resd 200010
mns_queue:
    resd 100005
mns_vis:
    resb 100005

section .text
global minScore
minScore:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r14d, edi               ; n
    mov     r9d, edx                ; roadsSize
    mov     rdx, rsi                ; roads
    lea     rbx, [rel mns_head]
    lea     rbp, [rel mns_to]
    lea     r15, [rel mns_wt]
    lea     r10, [rel mns_next]

    mov     rdi, rbx
    mov     ecx, r14d
    mov     eax, -1
    rep     stosd

    xor     r8d, r8d
.build:
    cmp     r8d, r9d
    jge     .built
    mov     rax, qword [rdx + r8*8]
    mov     edi, dword [rax]
    mov     ecx, dword [rax + 4]
    mov     esi, dword [rax + 8]
    lea     eax, [r8 + r8]
    mov     dword [rbp + rax*4], ecx
    mov     dword [r15 + rax*4], esi
    mov     r11d, dword [rbx + rdi*4]
    mov     dword [r10 + rax*4], r11d
    mov     dword [rbx + rdi*4], eax
    inc     eax
    mov     dword [rbp + rax*4], edi
    mov     dword [r15 + rax*4], esi
    mov     r11d, dword [rbx + rcx*4]
    mov     dword [r10 + rax*4], r11d
    mov     dword [rbx + rcx*4], eax
    inc     r8d
    jmp     .build

.built:
    lea     r11, [rel mns_vis]
    lea     r12, [rel mns_queue]
    mov     rdi, r11
    mov     ecx, r14d
    xor     eax, eax
    rep     stosb
    mov     byte [r11 + 1], 1
    mov     dword [r12], 1
    mov     r13d, 0x7fffffff
    xor     r8d, r8d
    mov     r9d, 1

.bfs:
    cmp     r8d, r9d
    jge     .done
    mov     eax, dword [r12 + r8*4]
    inc     r8d
    mov     ecx, dword [rbx + rax*4]
.edge:
    cmp     ecx, -1
    je      .bfs
    mov     edi, dword [r15 + rcx*4]
    cmp     edi, r13d
    jge     .no_min
    mov     r13d, edi
.no_min:
    mov     esi, dword [rbp + rcx*4]
    cmp     byte [r11 + rsi], 0
    jne     .edge_next
    mov     byte [r11 + rsi], 1
    mov     dword [r12 + r9*4], esi
    inc     r9d
.edge_next:
    mov     ecx, dword [r10 + rcx*4]
    jmp     .edge

.done:
    mov     eax, r13d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
