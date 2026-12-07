; LeetCode 98. Validate Binary Search Tree
; int isValidBST(struct TreeNode *root)
; 递归 + 开区间上下界（64 位）。
;
; System V AMD64 ABI: rdi = root

default rel

section .text
global isValidBST
isValidBST:
    mov     rsi, 0x8000000000000000
    mov     rdx, 0x7fffffffffffffff
    jmp     bst_check

bst_check:
    test    rdi, rdi
    jz      .good
    movsxd  r8, dword [rdi]
    cmp     r8, rsi
    jle     .bad
    cmp     r8, rdx
    jge     .bad
    push    rbx
    mov     rbx, rdi
    mov     r9, rsi
    mov     rdi, qword [rbx + 8]
    mov     rdx, r8
    call    bst_check
    test    eax, eax
    jz      .left_bad
    mov     rdi, qword [rbx + 16]
    movsxd  rsi, dword [rbx]
    mov     rdx, 0x7fffffffffffffff
    call    bst_check
    pop     rbx
    ret
.left_bad:
    pop     rbx
    xor     eax, eax
    ret
.good:
    mov     eax, 1
    ret
.bad:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
