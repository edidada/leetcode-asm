; LeetCode 111. Minimum Depth of Binary Tree
; int minDepth(struct TreeNode *root)
; 空子树不计入深度：只有一侧存在时取那一侧，两侧都存在时取较小值。
;
; System V AMD64 ABI

default rel

section .text
global minDepth
minDepth:
    test    rdi, rdi
    jz      .zero
    push    rbx
    push    r12
    sub     rsp, 8
    mov     rbx, rdi
    mov     rax, qword [rbx + 8]
    mov     rcx, qword [rbx + 16]
    test    rax, rax
    jz      .only_right
    test    rcx, rcx
    jz      .only_left
    mov     rdi, rax
    call    minDepth
    mov     r12d, eax
    mov     rdi, qword [rbx + 16]
    call    minDepth
    cmp     eax, r12d
    jl      .min_done
    mov     eax, r12d
.min_done:
    inc     eax
    jmp     .out
.only_left:
    mov     rdi, rax
    call    minDepth
    inc     eax
    jmp     .out
.only_right:
    mov     rdi, rcx
    call    minDepth
    inc     eax
    jmp     .out
.out:
    add     rsp, 8
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
