; LeetCode 938. Range Sum of BST
; int rangeSumBST(struct TreeNode *root, int low, int high)
; 利用 BST 性质剪枝：结点值小于 low 只走右子树，大于 high 只走左子树，否则累加并两侧递归。
;
; System V AMD64 ABI

default rel

section .text
global rangeSumBST
rangeSumBST:
    test    rdi, rdi
    jz      .zero
    mov     eax, dword [rdi]
    cmp     eax, esi
    jl      .go_right
    cmp     eax, edx
    jg      .go_left
    push    rbx
    push    rbp
    push    r12
    push    r13
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12d, eax
    mov     r13d, esi
    mov     ebp, edx
    mov     rdi, qword [rbx + 8]
    mov     esi, r13d
    mov     edx, ebp
    call    rangeSumBST
    mov     dword [rsp], eax
    mov     rdi, qword [rbx + 16]
    mov     esi, r13d
    mov     edx, ebp
    call    rangeSumBST
    add     eax, dword [rsp]
    add     eax, r12d
    add     rsp, 8
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.go_left:
    mov     rdi, qword [rdi + 8]
    jmp     rangeSumBST
.go_right:
    mov     rdi, qword [rdi + 16]
    jmp     rangeSumBST
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
