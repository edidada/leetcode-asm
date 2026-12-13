; LeetCode 700. Search in a Binary Search Tree
; struct TreeNode *searchBST(struct TreeNode *root, int val)
; 从根按 BST 有序性一路下滑，命中返回该节点，走到空返回 NULL。
;
; TreeNode: val@0, left@8, right@16
; System V AMD64 ABI: rdi = root, esi = val, 返回值 rax

default rel

section .text
global searchBST
searchBST:
.loop:
    test    rdi, rdi
    jz      .null
    mov     eax, [rdi]
    cmp     esi, eax
    je      .hit
    jl      .goL
    mov     rdi, [rdi + 16]
    jmp     .loop
.goL:
    mov     rdi, [rdi + 8]
    jmp     .loop
.hit:
    mov     rax, rdi
    ret
.null:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
