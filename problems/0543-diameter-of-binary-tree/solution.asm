; LeetCode 543. Diameter of Binary Tree
; int diameterOfBinaryTree(struct TreeNode *root)
;
; 后序求高度，同时用「左高 + 右高」更新全局最大直径（边数）。

default rel

section .bss
align 4
best543: resd 1

section .text

h543:
    test    rdi, rdi
    jz      .zero
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     rdi, [rbx + 8]
    call    h543
    mov     r12d, eax
    mov     rdi, [rbx + 16]
    call    h543
    mov     r13d, eax
    mov     edx, r12d
    add     edx, r13d
    cmp     edx, [rel best543]
    jle     .nomax
    mov     [rel best543], edx
.nomax:
    mov     eax, r12d
    cmp     eax, r13d
    jge     .ret
    mov     eax, r13d
.ret:
    inc     eax
    pop     r13
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    ret

global diameterOfBinaryTree
diameterOfBinaryTree:
    mov     dword [rel best543], 0
    call    h543
    mov     eax, [rel best543]
    ret