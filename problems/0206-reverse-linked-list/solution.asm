; LeetCode 206. Reverse Linked List
; struct ListNode *reverseList(struct ListNode *head)
; 经典三指针迭代反转。
;
; ListNode: val 在偏移 0，next 在偏移 8

default rel

section .text
global reverseList
reverseList:
    xor     eax, eax                ; prev = NULL

.loop:
    test    rdi, rdi
    jz      .done
    mov     rdx, qword [rdi + 8]    ; next = cur->next
    mov     qword [rdi + 8], rax    ; cur->next = prev
    mov     rax, rdi                ; prev = cur
    mov     rdi, rdx                ; cur = next
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
