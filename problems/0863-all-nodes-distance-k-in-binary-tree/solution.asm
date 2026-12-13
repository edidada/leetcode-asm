; 863. All Nodes Distance K in Binary Tree
; int *distanceK(struct TreeNode *root, struct TreeNode *target, int k, int *returnSize)
; DFS 建下标表（节点指针 + 父下标），再从 target 做 BFS（left/right/parent），按队列顺序收集距离为 k 的节点值。
default rel
section .bss
align 32
n863:   resd 2
sp863:  resq 1024
sq863:  resd 1024
arr863: resq 1024
par863: resd 1024
d863:   resd 1024
q863:   resd 1024
out863: resd 1024
section .text
global f863_find
f863_find:
    lea     rdx, [rel arr863]
    xor     ecx, ecx
.f1:
    mov     eax, [rel n863]
    cmp     ecx, eax
    jge     .f2
    movsxd  rax, ecx
    cmp     rdi, [rdx + rax*8]
    je      .f3
    inc     ecx
    jmp     .f1
.f2:
    mov     eax, -1
    ret
.f3:
    mov     eax, ecx
    ret

global distanceK
distanceK:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12, rdi
    mov     r13, rsi
    mov     r14d, edx
    mov     r15, rcx
    mov     dword [rel n863], 0
    lea     rbx, [rel sp863]
    lea     rbp, [rel sq863]
    mov     [rbx], r12
    mov     dword [rbp], -1
    mov     r8d, 1
.dfs:
    test    r8d, r8d
    jz      .dfsd
    dec     r8d
    movsxd  rax, r8d
    mov     r9, [rbx + rax*8]
    mov     r10d, [rbp + rax*4]
    mov     eax, [rel n863]
    movsxd  rax, eax
    lea     rdx, [rel arr863]
    mov     [rdx + rax*8], r9
    lea     rdx, [rel par863]
    mov     [rdx + rax*4], r10d
    inc     eax
    mov     [rel n863], eax
    mov     rdx, [r9 + 8]
    test    rdx, rdx
    jz      .d1
    movsxd  rax, r8d
    mov     [rbx + rax*8], rdx
    mov     edx, [rel n863]
    dec     edx
    mov     [rbp + rax*4], edx
    inc     r8d
.d1:
    mov     rdx, [r9 + 16]
    test    rdx, rdx
    jz      .dfs
    movsxd  rax, r8d
    mov     [rbx + rax*8], rdx
    mov     edx, [rel n863]
    dec     edx
    mov     [rbp + rax*4], edx
    inc     r8d
    jmp     .dfs
.dfsd:
    mov     rdi, r13
    call    f863_find
    mov     r9d, eax
    cmp     r9d, -1
    jne     .d2
    xor     eax, eax
    mov     dword [r15], 0
    jmp     .ret
.d2:
    lea     rbx, [rel d863]
    mov     ecx, [rel n863]
    xor     eax, eax
.dz:
    cmp     eax, ecx
    jge     .dzd
    mov     dword [rbx + rax*4], -1
    inc     eax
    jmp     .dz
.dzd:
    mov     dword [rbx + r9*4], 0
    lea     rbp, [rel q863]
    mov     [rbp], r9d
    mov     r8d, 1
    xor     r10d, r10d
.bfs:
    cmp     r10d, r8d
    jge     .bfsd
    movsxd  rax, r10d
    mov     r11d, [rbp + rax*4]
    inc     r10d
    mov     r13d, [rbx + r11*4]
    mov     r9d, 0
.n3:
    cmp     r9d, 3
    jge     .bfs
    movsxd  rax, r11d
    lea     rdx, [rel arr863]
    mov     rsi, [rdx + rax*8]
    cmp     r9d, 0
    jne     .n3b
    mov     rsi, [rsi + 8]
    jmp     .n3c
.n3b:
    cmp     r9d, 1
    jne     .n3d
    mov     rsi, [rsi + 16]
    jmp     .n3c
.n3d:
    lea     rdx, [rel par863]
    mov     eax, [rdx + rax*4]
    cmp     eax, -1
    je      .n3n
    movsxd  rax, eax
    lea     rdx, [rel arr863]
    mov     rsi, [rdx + rax*8]
.n3c:
    test    rsi, rsi
    jz      .n3n
    mov     rdi, rsi
    push    r8
    push    r9
    push    r10
    push    r11
    call    f863_find
    pop     r11
    pop     r10
    pop     r9
    pop     r8
    cmp     eax, -1
    je      .n3n
    movsxd  rax, eax
    cmp     dword [rbx + rax*4], -1
    jne     .n3n
    mov     edx, r13d
    inc     edx
    mov     [rbx + rax*4], edx
    mov     [rbp + r8*4], eax
    inc     r8d
.n3n:
    inc     r9d
    jmp     .n3
.bfsd:
    lea     rbx, [rel out863]
    xor     ecx, ecx
    xor     esi, esi
.col:
    cmp     ecx, r8d
    jge     .cold
    movsxd  rax, ecx
    mov     edx, [rbp + rax*4]
    movsxd  rdx, edx
    lea     rdi, [rel d863]
    mov     edi, [rdi + rdx*4]
    cmp     edi, r14d
    jne     .coln
    movsxd  rdi, esi
    lea     r9, [rel arr863]
    mov     r9, [r9 + rdx*8]
    mov     r9d, [r9]
    mov     [rbx + rdi*4], r9d
    inc     esi
.coln:
    inc     ecx
    jmp     .col
.cold:
    mov     [r15], esi
    lea     rax, [rel out863]
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits