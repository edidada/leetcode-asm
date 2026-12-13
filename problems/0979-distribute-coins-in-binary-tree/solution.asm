; LeetCode 979. Distribute Coins in Binary Tree
; int distributeCoins(struct TreeNode *root)
;
; 后序遍历，返回子树的「盈余金币数」= 金币数 - 节点数。
; 每条边必须搬运的硬币数就是子树盈余的绝对值，累加即答案。

default rel

section .bss
ans979: resd 1

section .text

global distributeCoins
distributeCoins:
    mov     dword [ans979], 0
    call    .d
    mov     eax, [ans979]
    ret
.d:
    test    rdi, rdi
    jz      .zero
    push    rbx
    push    rbp
    push    r12
    mov     rbp, rdi
    mov     rdi, [rbp + 8]
    call    .d
    mov     ebx, eax
    mov     rdi, [rbp + 16]
    call    .d
    mov     r12d, eax
    mov     r8d, ebx
    test    r8d, r8d
    jns     .a1
    neg     r8d
.a1:
    mov     r9d, r12d
    test    r9d, r9d
    jns     .a2
    neg     r9d
.a2:
    add     r8d, r9d
    add     [ans979], r8d
    mov     eax, ebx
    add     eax, r12d
    add     eax, [rbp]
    dec     eax
    pop     r12
    pop     rbp
    pop     rbx
    ret
.zero:
    xor     eax, eax
    ret
