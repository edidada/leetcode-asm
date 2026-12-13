; LeetCode 897. Increasing Order Search Tree
; struct TreeNode *increasingBST(struct TreeNode *root)
;
; 中序遍历，把节点按访问顺序挂到哑结点右侧，形成一条只有右指针的链。

default rel

section .bss
dummy897: resb 24
tail897:  resq 1

section .text

global increasingBST
increasingBST:
    mov     dword [dummy897], 0
    mov     qword [dummy897 + 8], 0
    mov     qword [dummy897 + 16], 0
    lea     rax, [dummy897]
    mov     [tail897], rax
    call    .in
    mov     rax, [dummy897 + 16]
    ret
.in:
    test    rdi, rdi
    jz      .r
    push    rdi
    mov     rdi, [rdi + 8]
    call    .in
    pop     rdi
    mov     r9, [rdi + 16]
    mov     r8, [tail897]
    mov     [r8 + 16], rdi
    mov     qword [rdi + 8], 0
    mov     qword [rdi + 16], 0
    mov     [tail897], rdi
    mov     rdi, r9
    call    .in
.r:
    ret
