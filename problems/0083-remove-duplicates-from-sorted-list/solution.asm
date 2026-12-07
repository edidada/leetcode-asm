; LeetCode 83. Remove Duplicates from Sorted List
; struct ListNode *deleteDuplicates(struct ListNode *head)
; 单指针摘除重复后继。
;
; System V AMD64 ABI: rdi = head

default rel

section .text
global deleteDuplicates
deleteDuplicates:
    test    rdi, rdi
    jz      .null
    mov     r8, rdi
.loop:
    mov     r9, qword [r8 + 8]
    test    r9, r9
    jz      .done
    mov     eax, dword [r9]
    cmp     eax, dword [r8]
    jne     .advance
    mov     r10, qword [r9 + 8]
    mov     qword [r8 + 8], r10
    jmp     .loop
.advance:
    mov     r8, r9
    jmp     .loop
.done:
    mov     rax, rdi
    ret
.null:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
