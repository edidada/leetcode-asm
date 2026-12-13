; LeetCode 814. Binary Tree Pruning
; struct TreeNode *pruneTree(struct TreeNode *root)
;
; 后序遍历：先剪左右子树，再判断当前节点是否「值为 0 且无子节点」，是则剪掉。

default rel

section .text

global pruneTree
pruneTree:
    test    rdi, rdi
    jz      .null
    push    rdi
    mov     rdi, [rdi + 8]
    call    pruneTree
    pop     rdi
    mov     [rdi + 8], rax
    push    rdi
    mov     rdi, [rdi + 16]
    call    pruneTree
    pop     rdi
    mov     [rdi + 16], rax
    cmp     dword [rdi], 0
    jne     .keep
    cmp     qword [rdi + 8], 0
    jne     .keep
    cmp     qword [rdi + 16], 0
    jne     .keep
    xor     eax, eax
    ret
.keep:
    mov     rax, rdi
    ret
.null:
    xor     eax, eax
    ret
