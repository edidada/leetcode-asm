; LeetCode 257. Binary Tree Paths
; char **binaryTreePaths(struct TreeNode *root, int *returnSize)
;
; DFS 维护当前路径数组 stk257（按深度存节点值），叶子节点处格式化 "a->b->c"。

default rel

section .bss
out257: resq 256
buf257: resb 16384
stk257: resd 512
dep257: resd 1
rs257:  resq 1

section .text

global binaryTreePaths
binaryTreePaths:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     [rs257], rsi
    mov     dword [dep257], 0
    lea     r15, [buf257]
    xor     r14d, r14d
    call    .dfs
    mov     rsi, [rs257]
    mov     [rsi], r14d
    lea     rax, [out257]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.dfs:
    test    rdi, rdi
    je      .r
    push    rbx
    mov     rbx, rdi
    mov     eax, [dep257]
    mov     edx, [rbx]
    lea     r8, [stk257]
    mov     [r8 + rax*4], edx
    inc     eax
    mov     [dep257], eax
    mov     rcx, [rbx + 8]
    mov     rdx, [rbx + 16]
    or      rcx, rdx
    jnz     .nl
    call    .emit
    jmp     .pop
.nl:
    mov     rdi, [rbx + 8]
    call    .dfs
    mov     rdi, [rbx + 16]
    call    .dfs
.pop:
    dec     dword [dep257]
    pop     rbx
.r:
    ret
.emit:
    lea     rax, [out257]
    mov     [rax + r14*8], r15
    xor     ecx, ecx
.el:
    cmp     ecx, [dep257]
    jge     .ed
    test    ecx, ecx
    jz      .e1
    mov     byte [r15], 45
    inc     r15
    mov     byte [r15], 62
    inc     r15
.e1:
    lea     rax, [stk257]
    mov     eax, [rax + rcx*4]
    call    .wnum
    inc     ecx
    jmp     .el
.ed:
    mov     byte [r15], 0
    inc     r15
    inc     r14d
    ret
.wnum:
    movsxd  rax, eax
    test    rax, rax
    jns     .d0
    mov     byte [r15], 45
    inc     r15
    neg     rax
.d0:
    mov     r9d, 10
    xor     r8d, r8d
.d1:
    xor     edx, edx
    div     r9
    add     dl, 48
    push    rdx
    inc     r8d
    test    rax, rax
    jnz     .d1
.d2:
    pop     rdx
    mov     [r15], dl
    inc     r15
    dec     r8d
    jnz     .d2
    ret
