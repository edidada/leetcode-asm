; LeetCode 86. Partition List
; struct ListNode *partition(struct ListNode *head, int x)
; 两条哑结点链表拼接。
;
; System V AMD64 ABI: rdi = head, esi = x

default rel

section .bss
align 8
pl_less:
    resq 2
pl_great:
    resq 2

section .text
global partition
partition:
    lea     r8, [rel pl_less]
    lea     r9, [rel pl_great]
    mov     qword [r8 + 8], 0
    mov     qword [r9 + 8], 0
    mov     r10, r8
    mov     r11, r9
.loop:
    test    rdi, rdi
    jz      .join
    mov     rax, qword [rdi + 8]
    mov     ecx, dword [rdi]
    cmp     ecx, esi
    jge     .great
    mov     qword [r10 + 8], rdi
    mov     r10, rdi
    jmp     .next
.great:
    mov     qword [r11 + 8], rdi
    mov     r11, rdi
.next:
    mov     rdi, rax
    jmp     .loop
.join:
    mov     qword [r11 + 8], 0
    mov     rax, qword [r9 + 8]
    mov     qword [r10 + 8], rax
    mov     rax, qword [r8 + 8]
    test    rax, rax
    jnz     .out
    mov     rax, qword [r9 + 8]
.out:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
