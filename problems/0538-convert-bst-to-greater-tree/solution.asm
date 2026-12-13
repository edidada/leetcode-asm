; LeetCode 538. Convert BST to Greater Tree
; struct TreeNode *convertBST(struct TreeNode *root)
;
; 反中序遍历（右-根-左）累加即可得到「所有大于等于当前值之和」。

default rel

section .bss
align 4
sum538: resd 1

section .text

rev538:
    test    rdi, rdi
    jz      .ret
    push    rbx
    mov     rbx, rdi
    mov     rdi, [rbx + 16]
    call    rev538
    mov     eax, [rbx]
    add     eax, [rel sum538]
    mov     [rel sum538], eax
    mov     [rbx], eax
    mov     rdi, [rbx + 8]
    call    rev538
    pop     rbx
.ret:
    ret

global convertBST
convertBST:
    push    rbx
    mov     rbx, rdi
    mov     dword [rel sum538], 0
    call    rev538
    mov     rax, rbx
    pop     rbx
    ret