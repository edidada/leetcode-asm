; LeetCode 1325. Delete Leaves With a Given Value
; struct TreeNode* removeLeafNodes(struct TreeNode* root, int target)
;
; 后序遍历：先处理子树，再判断自身是否变成值为 target 的叶子。

section .text
global removeLeafNodes
removeLeafNodes:
    push    rbx
    push    r12
    mov     rbx, rdi
    mov     r12d, esi
    test    rbx, rbx
    jz      .null

    mov     rdi, [rbx+8]
    mov     esi, r12d
    call    removeLeafNodes
    mov     [rbx+8], rax
    mov     rdi, [rbx+16]
    mov     esi, r12d
    call    removeLeafNodes
    mov     [rbx+16], rax

    mov     rax, [rbx+8]
    or      rax, [rbx+16]
    jnz     .keep
    mov     eax, [rbx]
    cmp     eax, r12d
    je      .null
.keep:
    mov     rax, rbx
    pop     r12
    pop     rbx
    ret
.null:
    xor     eax, eax
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits