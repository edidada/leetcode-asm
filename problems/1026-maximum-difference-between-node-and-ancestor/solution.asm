; LeetCode 1026. Maximum Difference Between Node and Ancestor
; int maxAncestorDiff(struct TreeNode* root)
;
; 从根往下 DFS，携带路径上的最小值和最大值；每个节点用 max-min 更新答案。

section .bss
align 4
best: resd 1

section .text
global maxAncestorDiff
maxAncestorDiff:
    push    rbx
    sub     rsp, 8
    mov     dword [rel best], 0
    mov     esi, [rdi]
    mov     edx, esi
    call    dfs
    mov     eax, [rel best]
    add     rsp, 8
    pop     rbx
    ret

; dfs(rdi=node, esi=mn, edx=mx)
dfs:
    test    rdi, rdi
    jz      .r0
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     rbx, rdi
    mov     ebp, esi
    mov     r12d, edx
    mov     eax, [rbx]
    cmp     eax, ebp
    jge     .n1
    mov     ebp, eax
.n1:
    cmp     eax, r12d
    jle     .n2
    mov     r12d, eax
.n2:
    mov     ecx, r12d
    sub     ecx, ebp
    cmp     ecx, [rel best]
    jle     .n3
    mov     [rel best], ecx
.n3:
    mov     r13, [rbx + 8]
    mov     r14, [rbx + 16]
    mov     rdi, r13
    mov     esi, ebp
    mov     edx, r12d
    call    dfs
    mov     rdi, r14
    mov     esi, ebp
    mov     edx, r12d
    call    dfs
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
.r0:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits