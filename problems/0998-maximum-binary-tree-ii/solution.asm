; LeetCode 998. Maximum Binary Tree II
; struct TreeNode *insertIntoMaxTree(struct TreeNode *root, int val)
;
; 新值是数组末尾元素：若比根大，就成为新根、原根作为左子树；
; 否则沿右子树递归插入（右子树对应数组后半段）。

default rel

section .bss
pool998: resb 768
idx998:  resd 1

section .text

global insertIntoMaxTree
insertIntoMaxTree:
    push    rbx
    push    rbp
    mov     ebx, esi
    mov     rbp, rdi
    cmp     dword [rdi], ebx
    jl      .newroot
    mov     rdi, [rbp + 16]
    test    rdi, rdi
    jz      .attach
    mov     esi, ebx
    call    insertIntoMaxTree
    mov     [rbp + 16], rax
    mov     rax, rbp
    jmp     .ret
.attach:
    call    .mknod
    mov     [rbp + 16], rax
    mov     rax, rbp
    jmp     .ret
.newroot:
    call    .mknod
    mov     [rax + 8], rbp
.ret:
    pop     rbp
    pop     rbx
    ret
.mknod:
    lea     rdx, [pool998]
    mov     eax, [idx998]
    imul    rcx, rax, 24
    add     rdx, rcx
    mov     [rdx], ebx
    mov     qword [rdx + 8], 0
    mov     qword [rdx + 16], 0
    inc     eax
    mov     [idx998], eax
    mov     rax, rdx
    ret
