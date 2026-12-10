; LeetCode 1123. Lowest Common Ancestor of Deepest Leaves
; struct TreeNode* lcaDeepestLeaves(struct TreeNode* root)
;
; dfs 返回 (最深叶子深度, 该子树里的答案节点)：
; 左右深度相等时答案就是当前节点，否则取更深那一侧的答案。

section .text
global lcaDeepestLeaves
lcaDeepestLeaves:
    push    rbx
    push    r12
    call    lc_dfs
    mov     rax, rdx
    pop     r12
    pop     rbx
    ret

; eax = 深度, rdx = 节点
lc_dfs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     rbx, rdi
    test    rbx, rbx
    jnz     .nz
    xor     eax, eax
    xor     edx, edx
    jmp     .end
.nz:
    mov     rdi, [rbx + 8]
    call    lc_dfs
    mov     r12d, eax
    mov     r13, rdx
    mov     rdi, [rbx + 16]
    call    lc_dfs
    mov     r14d, eax
    mov     r15, rdx
    cmp     r12d, r14d
    je      .same
    jl      .right
    lea     eax, [r12d + 1]
    mov     rdx, r13
    jmp     .end
.right:
    lea     eax, [r14d + 1]
    mov     rdx, r15
    jmp     .end
.same:
    lea     eax, [r12d + 1]
    mov     rdx, rbx
.end:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits