; LeetCode 222. Count Complete Tree Nodes
; int countNodes(struct TreeNode *root)
; 递归计数。
;
; System V AMD64 ABI: rdi = root

default rel

section .text
global countNodes
countNodes:
    test    rdi, rdi
    jz      .zero
    push    rbx
    mov     rbx, rdi
    mov     rdi, qword [rbx + 8]
    call    countNodes
    mov     rdi, qword [rbx + 16]
    push    rax
    call    countNodes
    pop     rdx
    add     eax, edx
    inc     eax
    pop     rbx
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
