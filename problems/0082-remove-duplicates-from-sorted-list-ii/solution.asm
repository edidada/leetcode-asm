; LeetCode 82. Remove Duplicates from Sorted List II
; struct ListNode *deleteDuplicates(struct ListNode *head)

default rel

section .text

global deleteDuplicates
deleteDuplicates:
    push    rbx
    push    r12
    sub     rsp, 16

    lea     rbx, [rsp]
    mov     [rbx + 8], rdi
    mov     r12, rbx
    mov     rcx, rdi
.loop:
    test    rcx, rcx
    jz      .done
    mov     r8, [rcx + 8]
    test    r8, r8
    jz      .advance
    mov     eax, [rcx]
    cmp     [r8], eax
    jne     .advance
.run:
    test    rcx, rcx
    jz      .run_done
    cmp     [rcx], eax
    jne     .run_done
    mov     rcx, [rcx + 8]
    jmp     .run
.run_done:
    mov     [r12 + 8], rcx
    jmp     .loop
.advance:
    mov     r12, rcx
    mov     rcx, r8
    jmp     .loop

.done:
    mov     rax, [rbx + 8]
    add     rsp, 16
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
