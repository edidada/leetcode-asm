; LeetCode 617. Merge Two Binary Trees
; struct TreeNode *mergeTrees(struct TreeNode *root1, struct TreeNode *root2)
; 若两个结点都存在则值相加，并递归合并左右子树；否则返回非空的那一边。
;
; TreeNode: val 在偏移 0，left 在偏移 8，right 在偏移 16

default rel

section .text
global mergeTrees
mergeTrees:
    test    rdi, rdi
    jz      .return_root2
    test    rsi, rsi
    jz      .return_root1

    push    rbx
    push    r12
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12, rsi

    mov     eax, dword [r12]
    add     dword [rbx], eax

    mov     rdi, qword [rbx + 8]
    mov     rsi, qword [r12 + 8]
    call    mergeTrees
    mov     qword [rbx + 8], rax

    mov     rdi, qword [rbx + 16]
    mov     rsi, qword [r12 + 16]
    call    mergeTrees
    mov     qword [rbx + 16], rax

    mov     rax, rbx
    add     rsp, 8
    pop     r12
    pop     rbx
    ret

.return_root2:
    mov     rax, rsi
    ret

.return_root1:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
