; LeetCode 114. Flatten Binary Tree to Linked List
; void flatten(struct TreeNode *root)

default rel

section .text

; struct TreeNode *f14(struct TreeNode *node)
f14:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    xor     r12d, r12d
    xor     r13d, r13d

    mov     rdi, [rbx + 8]
    test    rdi, rdi
    jz      .nl
    call    f14
    mov     r12, rax
.nl:
    mov     rdi, [rbx + 16]
    test    rdi, rdi
    jz      .nr
    call    f14
    mov     r13, rax
.nr:
    test    r12, r12
    jz      .noleft
    mov     rax, [rbx + 16]
    mov     [r12 + 16], rax
    mov     rax, [rbx + 8]
    mov     [rbx + 16], rax
    mov     qword [rbx + 8], 0
    test    r13, r13
    jz      .useleft
    mov     rax, r13
    jmp     .done
.useleft:
    mov     rax, r12
    jmp     .done
.noleft:
    test    r13, r13
    jz      .self
    mov     rax, r13
    jmp     .done
.self:
    mov     rax, rbx
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

global flatten
flatten:
    test    rdi, rdi
    jz      .out
    push    rbx
    call    f14
    pop     rbx
.out:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
