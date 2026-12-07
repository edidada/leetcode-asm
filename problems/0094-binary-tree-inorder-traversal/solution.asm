; LeetCode 94. Binary Tree Inorder Traversal
; int *inorderTraversal(struct TreeNode *root, int *returnSize)
; 递归中序，静态缓冲区 + 静态计数器。
;
; System V AMD64 ABI: rdi = root, rsi = returnSize

default rel

section .bss
align 4
it_res:
    resd 4096
it_idx:
    resd 1

section .text
global inorderTraversal
inorderTraversal:
    push    rbx
    mov     rbx, rsi
    lea     rax, [rel it_idx]
    mov     dword [rax], 0
    call    it_walk
    mov     eax, dword [rel it_idx]
    mov     dword [rbx], eax
    lea     rax, [rel it_res]
    pop     rbx
    ret

it_walk:
    test    rdi, rdi
    jz      .ret
    push    rbx
    mov     rbx, rdi
    mov     rdi, qword [rbx + 8]
    call    it_walk
    lea     rax, [rel it_idx]
    mov     ecx, dword [rax]
    lea     rdx, [rel it_res]
    mov     edi, dword [rbx]
    mov     dword [rdx + rcx * 4], edi
    inc     ecx
    mov     dword [rax], ecx
    mov     rdi, qword [rbx + 16]
    call    it_walk
    pop     rbx
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
