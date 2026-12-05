; LeetCode 226. Invert Binary Tree
; struct TreeNode *invertTree(struct TreeNode *root)
; 递归交换左右子树，并返回根结点。
;
; TreeNode: val 在偏移 0，left 在偏移 8，right 在偏移 16

default rel

section .text
global invertTree
invertTree:
    test    rdi, rdi
    jz      .null

    push    rbx
    mov     rbx, rdi

    mov     rax, qword [rbx + 8]
    mov     rdx, qword [rbx + 16]
    mov     qword [rbx + 8], rdx
    mov     qword [rbx + 16], rax

    mov     rdi, qword [rbx + 8]
    call    invertTree
    mov     rdi, qword [rbx + 16]
    call    invertTree

    mov     rax, rbx
    pop     rbx
    ret

.null:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
