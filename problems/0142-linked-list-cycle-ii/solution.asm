; LeetCode 142. Linked List Cycle II
; struct ListNode *detectCycle(struct ListNode *head)
;
; Floyd 判圈：快慢指针相遇后，一个指针回到 head，两指针同速再走，相遇点即入环点。

default rel

section .text

global detectCycle
detectCycle:
    mov     r8, rdi
    mov     r9, rdi
.loop:
    test    r9, r9
    jz      .nul
    mov     r9, [r9 + 8]
    test    r9, r9
    jz      .nul
    mov     r9, [r9 + 8]
    mov     r8, [r8 + 8]
    cmp     r9, r8
    jne     .loop
    mov     rax, rdi
.entry:
    cmp     rax, r8
    je      .found
    mov     rax, [rax + 8]
    mov     r8, [r8 + 8]
    jmp     .entry
.found:
    ret
.nul:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits