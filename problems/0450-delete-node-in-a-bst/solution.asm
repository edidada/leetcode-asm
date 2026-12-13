; LeetCode 450. Delete Node in a BST
; struct TreeNode *deleteNode450(struct TreeNode *root, int key)
; 递归定位；命中后若有两个孩子，用右子树最小结点顶替，并摘除该最小结点。
default rel

section .text
global deleteNode450

deleteNode450:
    test    rdi, rdi
    jz      .null
    push    rbx
    push    r12
    mov     rbx, rdi
    mov     r12d, esi
    mov     eax, [rbx]
    cmp     r12d, eax
    jl      .left
    jg      .right
    ; 命中
    mov     rax, [rbx + 8]
    test    rax, rax
    jz      .useright
    mov     rax, [rbx + 16]
    test    rax, rax
    jz      .useleft
    ; 找右子树最小结点
    mov     rcx, [rbx + 16]
.findmin:
    mov     rdx, [rcx + 8]
    test    rdx, rdx
    jz      .gotmin
    mov     rcx, rdx
    jmp     .findmin
.gotmin:
    mov     eax, [rcx]
    mov     [rbx], eax
    ; 从右子树摘除该最小结点
    mov     rdx, [rbx + 16]         ; parent
    mov     rcx, rdx                ; p
.strip:
    mov     rax, [rcx + 8]
    test    rax, rax
    jz      .delmin
    mov     rdx, rcx
    mov     rcx, rax
    jmp     .strip
.delmin:
    mov     rax, [rcx + 16]
    cmp     rdx, [rbx + 16]
    jne     .notroot
    mov     [rbx + 16], rax
    jmp     .retroot
.notroot:
    mov     [rdx + 8], rax
.retroot:
    mov     rax, rbx
    jmp     .ep
.useleft:
    mov     rax, [rbx + 8]
    jmp     .ep
.useright:
    mov     rax, [rbx + 16]
    jmp     .ep
.left:
    mov     rdi, [rbx + 8]
    mov     esi, r12d
    call    deleteNode450
    mov     [rbx + 8], rax
    mov     rax, rbx
    jmp     .ep
.right:
    mov     rdi, [rbx + 16]
    mov     esi, r12d
    call    deleteNode450
    mov     [rbx + 16], rax
    mov     rax, rbx
.ep:
    pop     r12
    pop     rbx
    ret
.null:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits