; LeetCode 24. Swap Nodes in Pairs
; struct ListNode *swapPairs(struct ListNode *head)
;
; 哑结点 + 每次处理两个节点：prev->first->second 变成 prev->second->first。
;
; System V AMD64 ABI: rdi = head

default rel

section .text

global swapPairs
swapPairs:
    push    rbx
    push    r12
    sub     rsp, 16

    mov     qword [rsp], 0          ; dummy.val
    mov     [rsp + 8], rdi          ; dummy.next = head
    mov     rbx, rsp                ; prev

.loop:
    mov     rax, [rbx + 8]          ; first
    test    rax, rax
    jz      .done
    mov     rcx, [rax + 8]          ; second
    test    rcx, rcx
    jz      .done

    mov     rdx, [rcx + 8]          ; second.next
    mov     [rbx + 8], rcx          ; prev.next = second
    mov     [rax + 8], rdx          ; first.next = second.next
    mov     [rcx + 8], rax          ; second.next = first
    mov     rbx, rax                ; prev = first
    jmp     .loop

.done:
    mov     rax, [rsp + 8]
    add     rsp, 16
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
