; LeetCode 783. Minimum Distance Between BST Nodes
; int minDiffInBST(struct TreeNode *root)
;
; 中序遍历 BST 得到有序序列，相邻两点差值的最小值即为答案。

default rel

section .bss
prev783: resd 1
best783: resd 1
has783:  resb 1

section .text

global minDiffInBST
minDiffInBST:
    mov     dword [best783], 0x7fffffff
    mov     byte [has783], 0
    call    .in
    mov     eax, [best783]
    ret
.in:
    test    rdi, rdi
    jz      .r
    push    rdi
    mov     rdi, [rdi + 8]
    call    .in
    pop     rdi
    mov     eax, [rdi]
    cmp     byte [has783], 0
    je      .first
    mov     edx, eax
    sub     edx, [prev783]
    cmp     edx, [best783]
    jge     .setp
    mov     [best783], edx
    jmp     .setp
.first:
    mov     byte [has783], 1
.setp:
    mov     [prev783], eax
    mov     rdi, [rdi + 16]
    call    .in
.r:
    ret
