; LeetCode 547. Number of Provinces
; int findCircleNum(int **isConnected, int n, int *isConnectedColSize)
;
; 逐点 DFS（显式栈）标记连通分量。

default rel

section .bss
align 4
vis547: resd 201
st547: resd 201

section .text

global findCircleNum
findCircleNum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel vis547]
    lea     r15, [rel st547]

    xor     ecx, ecx
.z:
    cmp     ecx, r13d
    jge     .zd
    movsxd  rax, ecx
    mov     dword [r14 + rax*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     ebp, ebp                 ; 计数
    xor     ebx, ebx                 ; i
.outer:
    cmp     ebx, r13d
    jge     .done
    movsxd  rax, ebx
    cmp     dword [r14 + rax*4], 0
    jne     .next
    inc     ebp
    mov     dword [r14 + rax*4], 1
    mov     dword [r15], ebx
    mov     r8d, 1                   ; top
.dfs:
    test    r8d, r8d
    jz      .next
    dec     r8d
    movsxd  rax, r8d
    mov     r9d, [r15 + rax*4]       ; v
    xor     r10d, r10d               ; u
.adj:
    cmp     r10d, r13d
    jge     .dfs
    movsxd  rax, r9d
    mov     rdx, [r12 + rax*8]
    movsxd  rax, r10d
    cmp     dword [rdx + rax*4], 0
    je      .an
    movsxd  rax, r10d
    cmp     dword [r14 + rax*4], 0
    jne     .an
    mov     dword [r14 + rax*4], 1
    movsxd  rax, r8d
    mov     [r15 + rax*4], r10d
    inc     r8d
.an:
    inc     r10d
    jmp     .adj
.next:
    inc     ebx
    jmp     .outer
.done:
    mov     eax, ebp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret