; LeetCode 144. Binary Tree Preorder Traversal
; int *preorderTraversal(struct TreeNode *root, int *returnSize)
; 递归前序。
;
; System V AMD64 ABI: rdi = root, rsi = returnSize

default rel

section .bss
align 4
pp_res:
    resd 4096
pp_idx:
    resd 1

section .text
global preorderTraversal
preorderTraversal:
    push    rbx
    mov     rbx, rsi
    mov     dword [rel pp_idx], 0
    call    pp_walk
    mov     eax, dword [rel pp_idx]
    mov     dword [rbx], eax
    lea     rax, [rel pp_res]
    pop     rbx
    ret

pp_walk:
    test    rdi, rdi
    jz      .ret
    push    rbx
    mov     rbx, rdi
    mov     ecx, dword [rel pp_idx]
    lea     rdx, [rel pp_res]
    mov     eax, dword [rbx]
    mov     dword [rdx + rcx * 4], eax
    inc     ecx
    mov     dword [rel pp_idx], ecx
    mov     rdi, qword [rbx + 8]
    call    pp_walk
    mov     rdi, qword [rbx + 16]
    call    pp_walk
    pop     rbx
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
