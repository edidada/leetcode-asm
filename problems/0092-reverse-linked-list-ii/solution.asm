; LeetCode 92. Reverse Linked List II
; struct ListNode *reverseBetween(struct ListNode *head, int left, int right)
; 哑结点 + 头插法翻转区间。
;
; System V AMD64 ABI: rdi = head, esi = left, edx = right

default rel

section .bss
align 8
rb_dummy:
    resq 2

section .text
global reverseBetween
reverseBetween:
    lea     r8, [rel rb_dummy]
    mov     qword [r8 + 8], rdi
    mov     r9, r8
    mov     ecx, esi
    dec     ecx
.pre:
    test    ecx, ecx
    jz      .pre_done
    mov     r9, qword [r9 + 8]
    dec     ecx
    jmp     .pre
.pre_done:
    mov     r10, qword [r9 + 8]
    mov     r11d, edx
    sub     r11d, esi
.loop:
    test    r11d, r11d
    jz      .done
    mov     rax, qword [r10 + 8]
    mov     rdx, qword [rax + 8]
    mov     qword [r10 + 8], rdx
    mov     rdx, qword [r9 + 8]
    mov     qword [rax + 8], rdx
    mov     qword [r9 + 8], rax
    dec     r11d
    jmp     .loop
.done:
    mov     rax, qword [r8 + 8]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
