; LeetCode 701. Insert into a Binary Search Tree
; struct TreeNode *insertIntoBST(struct TreeNode *root, int val)
;
; 按 BST 性质递归下探，遇到空位从静态节点池分配新节点挂上。

default rel

section .bss
pool701: resq 3*64
cnt701:  resq 1

section .text

global insertIntoBST
insertIntoBST:
.ins:
    test    rdi, rdi
    jz      .mk
    mov     eax, [rdi]
    cmp     esi, eax
    jl      .left
    mov     rdx, [rdi + 16]
    test    rdx, rdx
    jz      .newr
    push    rdi
    mov     rdi, rdx
    call    .ins
    pop     rdi
    mov     rax, rdi
    ret
.newr:
    push    rdi
    call    .mk
    pop     rdi
    mov     [rdi + 16], rax
    mov     rax, rdi
    ret
.left:
    mov     rdx, [rdi + 8]
    test    rdx, rdx
    jz      .newl
    push    rdi
    mov     rdi, rdx
    call    .ins
    pop     rdi
    mov     rax, rdi
    ret
.newl:
    push    rdi
    call    .mk
    pop     rdi
    mov     [rdi + 8], rax
    mov     rax, rdi
    ret
.mk:
    mov     rcx, [cnt701]
    inc     qword [cnt701]
    imul    rcx, rcx, 24
    lea     rax, [pool701]
    add     rax, rcx
    mov     [rax], esi
    mov     qword [rax + 8], 0
    mov     qword [rax + 16], 0
    ret
