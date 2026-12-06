; LeetCode 2095. Delete the Middle Node of a Linked List
; struct ListNode *deleteMiddle(struct ListNode *head)
; 快慢指针：快指针每次两步，慢指针一步，同时记录慢指针的前驱。
; 删除慢指针指向的节点；只有一个节点时返回 NULL。
;
; ListNode: val 在偏移 0，next 在偏移 8

default rel

section .text
global deleteMiddle
deleteMiddle:
    test    rdi, rdi
    jz      .null
    mov     rax, qword [rdi + 8]
    test    rax, rax
    jz      .null

    xor     edx, edx                ; prev = NULL
    mov     rax, rdi                ; slow
    mov     rcx, rdi                ; fast
.loop:
    test    rcx, rcx
    jz      .remove
    mov     r8, qword [rcx + 8]     ; fast->next
    test    r8, r8
    jz      .remove
    mov     rdx, rax                ; prev = slow
    mov     rax, qword [rax + 8]    ; slow = slow->next
    mov     rcx, qword [r8 + 8]     ; fast = fast->next->next
    jmp     .loop

.remove:
    mov     r8, qword [rax + 8]     ; slow->next
    mov     qword [rdx + 8], r8     ; prev->next = slow->next
    mov     rax, rdi
    ret

.null:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
