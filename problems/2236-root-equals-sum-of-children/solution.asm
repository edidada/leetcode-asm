; LeetCode 2236. Root Equals Sum of Children
; bool checkTree(struct TreeNode *root)
; root->val == root->left->val + root->right->val。
;
; TreeNode: val 在偏移 0，left 在偏移 8，right 在偏移 16

default rel

section .text
global checkTree
checkTree:
    mov     r8, qword [rdi + 8]     ; left
    mov     r9, qword [rdi + 16]    ; right
    mov     eax, dword [r8]
    add     eax, dword [r9]
    cmp     eax, dword [rdi]
    sete    al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
