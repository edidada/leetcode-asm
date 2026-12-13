; LeetCode 993. Cousins in Binary Tree
; bool isCousins(struct TreeNode *root, int x, int y)
;
; 逐层 BFS，记录进入队列时携带的父节点指针。
; 找到 x、y 的深度与父节点后判断：深度相同且父节点不同。

default rel

section .bss
qn993: resq 128
qp993: resq 128
dx993: resd 1
dy993: resd 1
px993: resq 1
py993: resq 1

section .text

global isCousins
isCousins:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, esi
    mov     r13d, edx
    lea     r14, [qn993]
    lea     r15, [qp993]
    mov     dword [dx993], -1
    mov     dword [dy993], -1
    mov     [r14], rdi
    mov     qword [r15], 0
    xor     r8d, r8d
    mov     r9d, 1
    xor     r11d, r11d
.lev:
    cmp     r8d, r9d
    jge     .end
    mov     r10d, r9d
.pl:
    cmp     r8d, r10d
    jge     .nextlev
    mov     rax, [r14 + r8*8]
    mov     rdx, [r15 + r8*8]
    inc     r8d
    mov     ecx, [rax]
    cmp     ecx, r12d
    je      .hitx
    cmp     ecx, r13d
    je      .hity
    jmp     .kids
.hitx:
    cmp     dword [dx993], -1
    jne     .kids
    mov     [dx993], r11d
    mov     [px993], rdx
    jmp     .kids
.hity:
    cmp     dword [dy993], -1
    jne     .kids
    mov     [dy993], r11d
    mov     [py993], rdx
.kids:
    mov     rcx, [rax + 8]
    test    rcx, rcx
    jz      .k2
    mov     [r14 + r9*8], rcx
    mov     [r15 + r9*8], rax
    inc     r9d
.k2:
    mov     rcx, [rax + 16]
    test    rcx, rcx
    jz      .pl
    mov     [r14 + r9*8], rcx
    mov     [r15 + r9*8], rax
    inc     r9d
    jmp     .pl
.nextlev:
    inc     r11d
    jmp     .lev
.end:
    mov     eax, [dx993]
    cmp     eax, [dy993]
    jne     .no
    cmp     eax, -1
    je      .no
    mov     rax, [px993]
    cmp     rax, [py993]
    je      .no
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
