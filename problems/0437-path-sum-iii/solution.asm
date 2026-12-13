; LeetCode 437. Path Sum III
; int pathSum437(struct TreeNode *root, int targetSum)
; 双递归：对每个结点统计以其为起点的目标和路径数，再递归左右子树。
default rel

section .text
global pathSum437

; rdi = 结点，esi = 剩余目标，eax = 以该结点为起点的路径数
countDown437:
    test    rdi, rdi
    jz      .zero
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi
    xor     r13d, r13d
    mov     eax, [rbx]
    cmp     eax, r12d
    jne     .nocount
    mov     r13d, 1
.nocount:
    mov     rdi, [rbx + 8]
    mov     esi, r12d
    sub     esi, [rbx]
    call    countDown437
    add     r13d, eax
    mov     rdi, [rbx + 16]
    mov     esi, r12d
    sub     esi, [rbx]
    call    countDown437
    add     r13d, eax
    mov     eax, r13d
    pop     r13
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    ret

pathSum437:
    test    rdi, rdi
    jz      .zero
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi
    xor     r13d, r13d
    mov     rdi, rbx
    mov     esi, r12d
    call    countDown437
    add     r13d, eax
    mov     rdi, [rbx + 8]
    mov     esi, r12d
    call    pathSum437
    add     r13d, eax
    mov     rdi, [rbx + 16]
    mov     esi, r12d
    call    pathSum437
    add     r13d, eax
    mov     eax, r13d
    pop     r13
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits