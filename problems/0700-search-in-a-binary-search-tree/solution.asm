; LeetCode 700. Search in a Binary Search Tree
; struct TreeNode *searchBST(struct TreeNode *root, int val)
;
; 按 BST 性质迭代下探，相等即返回节点，走到空返回 NULL。

default rel

section .text

global searchBST
searchBST:
.loop:
    test    rdi, rdi
    jz      .nf
    mov     eax, [rdi]
    cmp     eax, esi
    je      .found
    jl      .right
    mov     rdi, [rdi + 8]
    jmp     .loop
.right:
    mov     rdi, [rdi + 16]
    jmp     .loop
.found:
    mov     rax, rdi
    ret
.nf:
    xor     eax, eax
    ret
