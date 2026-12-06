; LeetCode 160. Intersection of Two Linked Lists
; struct ListNode *getIntersectionNode(struct ListNode *headA, struct ListNode *headB)
; 走完自己的链表就换到对方起点，两个指针走过相同总长度后必然在交点相遇。
;
; System V AMD64 ABI

default rel

section .text
global getIntersectionNode
getIntersectionNode:
    mov     r8, rdi
    mov     r9, rsi
.loop:
    cmp     rdi, rsi
    je      .done
    test    rdi, rdi
    jz      .a_null
    mov     rdi, qword [rdi + 8]
    jmp     .b_step
.a_null:
    mov     rdi, r9
.b_step:
    test    rsi, rsi
    jz      .b_null
    mov     rsi, qword [rsi + 8]
    jmp     .loop
.b_null:
    mov     rsi, r8
    jmp     .loop
.done:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
