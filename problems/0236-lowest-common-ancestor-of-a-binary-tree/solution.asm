; LeetCode 236. Lowest Common Ancestor of a Binary Tree
; struct TreeNode *lowestCommonAncestor(struct TreeNode *root, struct TreeNode *p, struct TreeNode *q)
; 后序递归：左右子树各自命中的节点，若两边都非空则当前节点即为 LCA。
;
; TreeNode: val 0, left 8, right 16

default rel

section .text
global lowestCommonAncestor
lowestCommonAncestor:
    test    rdi, rdi
    jz      .null
    cmp     rdi, rsi
    je      .self
    cmp     rdi, rdx
    je      .self

    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12, rsi
    mov     r13, rdx

    mov     rdi, qword [rbx + 8]
    mov     rsi, r12
    mov     rdx, r13
    call    lowestCommonAncestor
    mov     r14, rax

    mov     rdi, qword [rbx + 16]
    mov     rsi, r12
    mov     rdx, r13
    call    lowestCommonAncestor
    mov     r15, rax

    test    r14, r14
    jz      .only_right
    test    r15, r15
    jz      .only_left
    mov     rax, rbx
    jmp     .pop
.only_left:
    mov     rax, r14
    jmp     .pop
.only_right:
    mov     rax, r15
.pop:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.null:
    xor     eax, eax
    ret
.self:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits