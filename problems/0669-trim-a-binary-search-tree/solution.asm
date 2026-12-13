; LeetCode 669. Trim a Binary Search Tree
; struct TreeNode *trimBST(struct TreeNode *root, int low, int high)
; 出界的节点整棵砍掉：小于 low 只保留右子树，大于 high 只保留左子树；
; 在区间内的节点递归修剪两个孩子。
;
; TreeNode: val@0, left@8, right@16
; System V AMD64 ABI: rdi = root, esi = low, edx = high, 返回值 rax

default rel

section .text
global trimBST
trimBST:
    test    rdi, rdi
    jz      .null
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
.t:
    test    rbx, rbx
    jz      .retnull
    mov     eax, [rbx]
    cmp     eax, r12d
    jge     .hi
    mov     rbx, [rbx + 16]
    jmp     .t
.hi:
    cmp     eax, r13d
    jle     .in
    mov     rbx, [rbx + 8]
    jmp     .t
.in:
    mov     rdi, [rbx + 8]
    mov     esi, r12d
    mov     edx, r13d
    call    trimBST
    mov     [rbx + 8], rax
    mov     rdi, [rbx + 16]
    mov     esi, r12d
    mov     edx, r13d
    call    trimBST
    mov     [rbx + 16], rax
    mov     rax, rbx
    jmp     .out
.retnull:
    xor     eax, eax
.out:
    pop     r13
    pop     r12
    pop     rbx
    ret
.null:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
