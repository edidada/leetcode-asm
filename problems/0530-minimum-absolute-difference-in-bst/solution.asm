; LeetCode 530. Minimum Absolute Difference in BST
; int getMinimumDifference(struct TreeNode *root)
;
; 中序遍历得到有序序列，相邻差值的最小值即答案。

default rel

section .bss
align 4
prev530: resd 1
min530: resd 1

section .text

in530:
    test    rdi, rdi
    jz      .ret
    push    rbx
    mov     rbx, rdi
    mov     rdi, [rbx + 8]
    call    in530
    mov     eax, [rbx]
    mov     edx, [rel prev530]
    cmp     edx, -1
    je      .setp
    mov     ecx, eax
    sub     ecx, edx
    cmp     ecx, [rel min530]
    jge     .setp
    mov     [rel min530], ecx
.setp:
    mov     [rel prev530], eax
    mov     rdi, [rbx + 16]
    call    in530
    pop     rbx
.ret:
    ret

global getMinimumDifference
getMinimumDifference:
    mov     dword [rel prev530], -1
    mov     dword [rel min530], 0x7fffffff
    call    in530
    mov     eax, [rel min530]
    ret