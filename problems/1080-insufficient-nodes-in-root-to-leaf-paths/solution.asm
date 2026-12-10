; LeetCode 1080. Insufficient Nodes in Root to Leaf Paths
; struct TreeNode* sufficientSubset(struct TreeNode* root, int limit)
;
; 后序遍历：dfs(node, remain) 表示"还要再凑 remain 才能达到 limit"。
; 叶子节点留下来当且仅当 node->val >= remain；
; 内部节点只要还剩一个孩子就留下，两个孩子都被剪掉就整棵剪掉。

section .text
global sufficientSubset
sufficientSubset:
    push    rbx
    push    r12
    mov     r12d, esi
    call    ss_dfs
    pop     r12
    pop     rbx
    ret

; struct TreeNode* ss_dfs(struct TreeNode* node, int remain)
ss_dfs:
    push    rbx
    push    r12
    push    r13
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12d, esi
    xor     r13d, r13d
    test    rbx, rbx
    jnz     .nz
    mov     r13d, 0
    jmp     .end
.nz:
    mov     rax, [rbx + 8]
    or      rax, [rbx + 16]
    jnz     .inner
    mov     eax, [rbx]
    cmp     eax, r12d
    jge     .keep
    xor     r13d, r13d
    jmp     .end
.keep:
    mov     r13, rbx
    jmp     .end
.inner:
    mov     esi, r12d
    sub     esi, [rbx]
    mov     rdi, [rbx + 8]
    call    ss_dfs
    mov     [rbx + 8], rax
    mov     esi, r12d
    sub     esi, [rbx]
    mov     rdi, [rbx + 16]
    call    ss_dfs
    mov     [rbx + 16], rax
    mov     rax, [rbx + 8]
    or      rax, [rbx + 16]
    jz      .dead
    mov     r13, rbx
    jmp     .end
.dead:
    xor     r13d, r13d
.end:
    mov     rax, r13
    add     rsp, 8
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits