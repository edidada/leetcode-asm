; LeetCode 145. Binary Tree Postorder Traversal
; int *postorderTraversal(struct TreeNode *root, int *returnSize)
; 递归后序。
;
; System V AMD64 ABI: rdi = root, rsi = returnSize

default rel

section .bss
align 4
po_res:
    resd 4096
po_idx:
    resd 1

section .text
global postorderTraversal
postorderTraversal:
    push    rbx
    mov     rbx, rsi
    mov     dword [rel po_idx], 0
    call    po_walk
    mov     eax, dword [rel po_idx]
    mov     dword [rbx], eax
    lea     rax, [rel po_res]
    pop     rbx
    ret

po_walk:
    test    rdi, rdi
    jz      .ret
    push    rbx
    mov     rbx, rdi
    mov     rdi, qword [rbx + 8]
    call    po_walk
    mov     rdi, qword [rbx + 16]
    call    po_walk
    mov     ecx, dword [rel po_idx]
    lea     rdx, [rel po_res]
    mov     eax, dword [rbx]
    mov     dword [rdx + rcx * 4], eax
    inc     ecx
    mov     dword [rel po_idx], ecx
    pop     rbx
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
