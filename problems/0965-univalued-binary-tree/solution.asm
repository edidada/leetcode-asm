; LeetCode 965. Univalued Binary Tree
; bool isUnivalTree(struct TreeNode *root)
; 迭代遍历所有结点，检查值是否都等于根结点的值。
;
; TreeNode: val 在偏移 0，left 在偏移 8，right 在偏移 16

default rel

section .bss
unival_stack:
    resq 10000

section .text
global isUnivalTree
isUnivalTree:
    test    rdi, rdi
    jz      .true

    lea     r8, [rel unival_stack]
    mov     qword [r8], rdi
    mov     ecx, 1
    mov     esi, dword [rdi]        ; expected value

.loop:
    test    ecx, ecx
    jz      .true
    dec     ecx
    mov     rdi, qword [r8 + rcx*8]
    cmp     dword [rdi], esi
    jne     .false

    mov     r9, qword [rdi + 8]
    test    r9, r9
    jz      .right
    mov     qword [r8 + rcx*8], r9
    inc     ecx

.right:
    mov     r9, qword [rdi + 16]
    test    r9, r9
    jz      .loop
    mov     qword [r8 + rcx*8], r9
    inc     ecx
    jmp     .loop

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
