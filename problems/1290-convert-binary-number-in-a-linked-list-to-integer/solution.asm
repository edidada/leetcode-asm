; LeetCode 1290. Convert Binary Number in a Linked List to Integer
; int getDecimalValue(struct ListNode *head)
; 从头到尾遍历链表，每读一位执行 result = result * 2 + val。
;
; struct ListNode { int val; struct ListNode *next; };
; System V AMD64 ABI: rdi = head, 返回值 eax

default rel

section .text
global getDecimalValue
getDecimalValue:
    xor     eax, eax
.loop:
    test    rdi, rdi
    jz      .done
    shl     eax, 1
    or      eax, dword [rdi]        ; val 为 0 或 1
    mov     rdi, qword [rdi + 8]    ; next
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
