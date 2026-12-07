; LeetCode 19. Remove Nth Node From End of List
; struct ListNode *removeNthFromEnd(struct ListNode *head, int n)
; 哑结点 + 快慢指针。
;
; System V AMD64 ABI: rdi = head, esi = n

default rel

section .bss
align 8
rn_dummy:
    resq 2

section .text
global removeNthFromEnd
removeNthFromEnd:
    lea     r8, [rel rn_dummy]
    mov     qword [r8 + 8], rdi
    mov     r9, r8
    mov     r10, r8
    mov     ecx, esi
.pre:
    mov     r10, qword [r10 + 8]
    dec     ecx
    jnz     .pre
.loop:
    mov     r11, qword [r10 + 8]
    test    r11, r11
    jz      .remove
    mov     r10, r11
    mov     r9, qword [r9 + 8]
    jmp     .loop
.remove:
    mov     r11, qword [r9 + 8]
    mov     r11, qword [r11 + 8]
    mov     qword [r9 + 8], r11
    mov     rax, qword [r8 + 8]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
