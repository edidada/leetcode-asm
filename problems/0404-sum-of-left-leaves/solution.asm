; LeetCode 404. Sum of Left Leaves
; int sumOfLeftLeaves(struct TreeNode *root)
; 递归：左孩子是叶子时累加其值，否则继续递归；右子树始终递归。
;
; TreeNode: val 在偏移 0，left 在偏移 8，right 在偏移 16

default rel

section .text
global sumOfLeftLeaves
sumOfLeftLeaves:
    test    rdi, rdi
    jz      .zero

    push    rbx
    push    r12
    sub     rsp, 8
    mov     rbx, rdi
    xor     r12d, r12d

    mov     rdi, qword [rbx + 8]
    test    rdi, rdi
    jz      .right

    mov     rax, qword [rdi + 8]
    or      rax, qword [rdi + 16]
    jnz     .left_subtree
    mov     r12d, dword [rdi]
    jmp     .right

.left_subtree:
    call    sumOfLeftLeaves
    mov     r12d, eax

.right:
    mov     rdi, qword [rbx + 16]
    test    rdi, rdi
    jz      .done
    call    sumOfLeftLeaves
    add     r12d, eax

.done:
    mov     eax, r12d
    add     rsp, 8
    pop     r12
    pop     rbx
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
