; LeetCode 700. Search in a Binary Search Tree
; struct TreeNode *searchBST(struct TreeNode *root, int val)
; 利用 BST 性质迭代查找。
;
; TreeNode: val 在偏移 0，left 在偏移 8，right 在偏移 16

default rel

section .text
global searchBST
searchBST:
.loop:
    test    rdi, rdi
    jz      .done
    mov     eax, dword [rdi]
    cmp     eax, esi
    je      .done
    jl      .go_right
    mov     rdi, qword [rdi + 8]
    jmp     .loop

.go_right:
    mov     rdi, qword [rdi + 16]
    jmp     .loop

.done:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
