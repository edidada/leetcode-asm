; LeetCode 104. Maximum Depth of Binary Tree
; int maxDepth(struct TreeNode *root)
; 递归求左右子树深度，返回 1 + max(left, right)。
;
; TreeNode: val 在偏移 0，left 在偏移 8，right 在偏移 16

default rel

section .text
global maxDepth
maxDepth:
    test    rdi, rdi
    jz      .zero

    push    rbx
    push    r12
    sub     rsp, 8
    mov     rbx, rdi

    mov     rdi, qword [rbx + 8]    ; left
    call    maxDepth
    mov     r12d, eax

    mov     rdi, qword [rbx + 16]   ; right
    call    maxDepth

    cmp     r12d, eax
    cmovg   eax, r12d
    inc     eax

    add     rsp, 8
    pop     r12
    pop     rbx
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
