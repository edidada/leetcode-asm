; LeetCode 235. Lowest Common Ancestor of a Binary Search Tree
; struct TreeNode *lowestCommonAncestor(struct TreeNode *root, struct TreeNode *p, struct TreeNode *q)
; 利用 BST 有序性迭代下降：两结点都更小就往左，都更大就往右，否则当前结点即答案。
;
; System V AMD64 ABI

default rel

section .text
global lowestCommonAncestor
lowestCommonAncestor:
    mov     r8d, dword [rsi]
    mov     r9d, dword [rdx]
.loop:
    test    rdi, rdi
    jz      .null
    mov     eax, dword [rdi]
    cmp     r8d, eax
    jge     .p_ge
    cmp     r9d, eax
    jl      .go_left
    jmp     .found
.p_ge:
    cmp     r9d, eax
    jle     .found
    cmp     r8d, eax
    jg      .go_right
    jmp     .found
.go_left:
    mov     rdi, qword [rdi + 8]
    jmp     .loop
.go_right:
    mov     rdi, qword [rdi + 16]
    jmp     .loop
.found:
    mov     rax, rdi
    ret
.null:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
