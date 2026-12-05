; LeetCode 21. Merge Two Sorted Lists
; struct ListNode *mergeTwoLists(struct ListNode *list1, struct ListNode *list2)
; 栈上的哑结点作为新链表头，尾指针依次挂接较小结点。
;
; ListNode: val 在偏移 0，next 在偏移 8

default rel

section .text
global mergeTwoLists
mergeTwoLists:
    sub     rsp, 16
    mov     qword [rsp], 0          ; dummy.val / padding
    mov     qword [rsp + 8], 0      ; dummy.next = NULL
    mov     r8, rsp                 ; tail = &dummy

.loop:
    test    rdi, rdi
    jz      .append_list2
    test    rsi, rsi
    jz      .append_list1

    mov     eax, dword [rdi]
    cmp     eax, dword [rsi]
    jg      .take_list2

.take_list1:
    mov     qword [r8 + 8], rdi
    mov     r8, rdi
    mov     rdi, qword [rdi + 8]
    jmp     .loop

.take_list2:
    mov     qword [r8 + 8], rsi
    mov     r8, rsi
    mov     rsi, qword [rsi + 8]
    jmp     .loop

.append_list1:
    mov     qword [r8 + 8], rdi
    jmp     .done

.append_list2:
    mov     qword [r8 + 8], rsi

.done:
    mov     rax, qword [rsp + 8]
    add     rsp, 16
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
