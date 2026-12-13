; LeetCode 958. Check Completeness of a Binary Tree
; bool isCompleteTree(struct TreeNode *root)
;
; 层序遍历（含空指针占位）：一旦遇到空节点，之后就不能再出现非空节点。

default rel

section .bss
q958: resq 512

section .text

global isCompleteTree
isCompleteTree:
    lea     r11, [q958]
    mov     [r11], rdi
    xor     r8d, r8d
    mov     r9d, 1
    xor     r10d, r10d
.loop:
    cmp     r8d, r9d
    jge     .yes
    mov     rax, [r11 + r8*8]
    inc     r8d
    test    rax, rax
    jz      .null
    test    r10d, r10d
    jnz     .no
    mov     rcx, [rax + 8]
    mov     [r11 + r9*8], rcx
    inc     r9d
    mov     rcx, [rax + 16]
    mov     [r11 + r9*8], rcx
    inc     r9d
    jmp     .loop
.null:
    mov     r10d, 1
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

