; LeetCode 141. Linked List Cycle
; bool hasCycle(struct ListNode *head)
; 快慢指针：快指针每次两步，若与慢指针相遇则有环。
;
; System V AMD64 ABI

default rel

section .text
global hasCycle
hasCycle:
    mov     rax, rdi
    mov     rcx, rdi
.loop:
    test    rcx, rcx
    jz      .no
    mov     rdx, qword [rcx + 8]
    test    rdx, rdx
    jz      .no
    mov     rax, qword [rax + 8]
    mov     rcx, qword [rdx + 8]
    cmp     rax, rcx
    jne     .loop
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
