; LeetCode 236. Lowest Common Ancestor of a Binary Search Tree
; struct TreeNode *lowestCommonAncestor(struct TreeNode *root,
;                                      struct TreeNode *p, struct TreeNode *q)
; BST 有序性向下收敛。
;
; System V AMD64 ABI: rdi = root, rsi = p, rdx = q

default rel

section .text
global lowestCommonAncestor
lowestCommonAncestor:
.loop:
    mov     r8d, dword [rdi]
    mov     eax, dword [rsi]
    mov     ecx, dword [rdx]
    cmp     eax, r8d
    je      .found
    cmp     ecx, r8d
    je      .found
    cmp     eax, r8d
    jge     .chk_high
    cmp     ecx, r8d
    jge     .found
    mov     rdi, qword [rdi + 8]
    jmp     .loop
.chk_high:
    cmp     ecx, r8d
    jle     .found
    mov     rdi, qword [rdi + 16]
    jmp     .loop
.found:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
