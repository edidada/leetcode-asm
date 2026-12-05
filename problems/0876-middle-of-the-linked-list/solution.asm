; LeetCode 876. Middle of the Linked List
; struct ListNode *middleNode(struct ListNode *head)
; 快慢指针：快指针每次走两步，慢指针每次走一步。
;
; ListNode: val 在偏移 0，next 在偏移 8

default rel

section .text
global middleNode
middleNode:
    mov     rax, rdi                ; slow
    mov     rdx, rdi                ; fast

.loop:
    test    rdx, rdx
    jz      .done
    mov     rcx, qword [rdx + 8]    ; fast->next
    test    rcx, rcx
    jz      .done
    mov     rax, qword [rax + 8]    ; slow = slow->next
    mov     rdx, qword [rcx + 8]    ; fast = fast->next->next
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
