; 865. Smallest Subtree with all the Deepest Nodes
; struct TreeNode *subtreeWithAllDeepest(struct TreeNode *root)
; 递归返回 (子树高度, 覆盖本子树全部最深节点的最小子树根)：两侧高度相等取当前节点，否则取更深一侧。
default rel
section .text
global subtreeWithAllDeepest
subtreeWithAllDeepest:
    push    rbx
    push    r12
    push    r13
    call    f865
    mov     rax, rdx
    pop     r13
    pop     r12
    pop     rbx
    ret
f865:
    test    rdi, rdi
    jz      .null
    push    rbx
    push    r12
    push    r13
    mov     r12, rdi
    mov     rdi, [r12 + 8]
    call    f865
    mov     r13d, eax
    mov     rbx, rdx
    mov     rdi, [r12 + 16]
    call    f865
    cmp     r13d, eax
    je      .eq
    jl      .right
    lea     eax, [r13d + 1]
    mov     rdx, rbx
    jmp     .out
.right:
    inc     eax
    jmp     .out
.eq:
    lea     eax, [r13d + 1]
    mov     rdx, r12
.out:
    pop     r13
    pop     r12
    pop     rbx
    ret
.null:
    mov     eax, -1
    xor     edx, edx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits