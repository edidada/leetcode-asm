; LeetCode 110. Balanced Binary Tree
; bool isBalanced(struct TreeNode *root)
; 后序递归返回子树高度，若某处左右高度差超过 1 就返回 -1 作为标记。
;
; System V AMD64 ABI

default rel

section .text
global isBalanced
isBalanced:
    sub     rsp, 8
    call    bal_height
    add     rsp, 8
    cmp     eax, 0
    setge   al
    movzx   eax, al
    ret

bal_height:
    test    rdi, rdi
    jz      .zero
    push    rbx
    push    r12
    sub     rsp, 8
    mov     rbx, rdi
    mov     rdi, qword [rbx + 8]
    call    bal_height
    mov     r12d, eax
    cmp     r12d, 0
    jl      .bad
    mov     rdi, qword [rbx + 16]
    call    bal_height
    cmp     eax, 0
    jl      .bad
    mov     ecx, r12d
    sub     ecx, eax
    mov     edx, ecx
    sar     edx, 31
    xor     ecx, edx
    sub     ecx, edx
    cmp     ecx, 1
    jg      .bad
    cmp     r12d, eax
    jle     .keep
    mov     eax, r12d
.keep:
    inc     eax
    add     rsp, 8
    pop     r12
    pop     rbx
    ret
.bad:
    mov     eax, -1
    add     rsp, 8
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
