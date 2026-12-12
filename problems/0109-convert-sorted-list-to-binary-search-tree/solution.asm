; LeetCode 109. Convert Sorted List to Binary Search Tree
; struct TreeNode *sortedListToBST(struct ListNode *head)

default rel

extern malloc

section .text

; b9_rec(head, len)
b9_rec:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    test    r13d, r13d
    jle     .null
    mov     r14d, r13d
    shr     r14d, 1

    mov     rdi, r12
    mov     esi, r14d
    call    b9_rec
    mov     [rsp], rax

    mov     r15, r12
    xor     ebx, ebx
.mv:
    cmp     ebx, r14d
    jge     .mvd
    mov     r15, [r15 + 8]
    inc     ebx
    jmp     .mv
.mvd:
    mov     edi, 24
    call    malloc wrt ..plt
    mov     edx, [r15]
    mov     [rax], edx
    mov     rdx, [rsp]
    mov     [rax + 8], rdx
    mov     rbx, rax

    mov     rdi, [r15 + 8]
    mov     esi, r13d
    sub     esi, r14d
    dec     esi
    call    b9_rec
    mov     [rbx + 16], rax
    mov     rax, rbx
    jmp     .done
.null:
    xor     eax, eax
.done:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global sortedListToBST
sortedListToBST:
    mov     esi, 0
    test    rdi, rdi
    jz      .null
    mov     rcx, rdi
    xor     esi, esi
.cnt:
    test    rcx, rcx
    jz      .done
    inc     esi
    mov     rcx, [rcx + 8]
    jmp     .cnt
.done:
    jmp     b9_rec
.null:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
