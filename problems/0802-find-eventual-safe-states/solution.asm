; LeetCode 802. Find Eventual Safe States
; int *eventualSafeNodes(int **graph, int graphSize, int *graphColSize, int *returnSize)
;
; 三色 DFS：0 未访问 / 1 访问中（在栈上）/ 2 安全。
; 走到「访问中」的节点说明有环，整条链都不安全；能走完的节点标记为安全。
; 按编号升序收集所有安全节点。

default rel

section .bss
color802: resd 8192
out802:   resd 8192
rs802:    resq 1
cnt802:   resd 1

section .text

global eventualSafeNodes
eventualSafeNodes:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     ebp, esi
    mov     r13, rdx
    mov     [rs802], rcx
    lea     r14, [color802]
    lea     r15, [out802]
    mov     dword [cnt802], 0
    xor     ecx, ecx
.ini:
    cmp     ecx, ebp
    jge     .inid
    mov     dword [r14 + rcx*4], -1
    inc     ecx
    jmp     .ini
.inid:
    xor     ebx, ebx
.scan:
    cmp     ebx, ebp
    jge     .fin
    mov     edi, ebx
    call    .dfs
    test    eax, eax
    jz      .skip
    mov     eax, [cnt802]
    mov     [r15 + rax*4], ebx
    inc     eax
    mov     [cnt802], eax
.skip:
    inc     ebx
    jmp     .scan
.fin:
    mov     eax, [cnt802]
    mov     rcx, [rs802]
    mov     [rcx], eax
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.dfs:
    push    rbp
    push    rbx
    mov     ebp, edi
    mov     eax, [r14 + rbp*4]
    cmp     eax, 2
    je      .true
    cmp     eax, 1
    je      .false
    mov     dword [r14 + rbp*4], 1
    xor     ebx, ebx
.k:
    mov     eax, [r13 + rbp*4]
    cmp     ebx, eax
    jge     .succ
    mov     rax, [r12 + rbp*8]
    mov     edi, [rax + rbx*4]
    call    .dfs
    test    eax, eax
    jz      .false
    inc     ebx
    jmp     .k
.succ:
    mov     dword [r14 + rbp*4], 2
.true:
    mov     eax, 1
    jmp     .dret
.false:
    xor     eax, eax
.dret:
    pop     rbx
    pop     rbp
    ret
