; LeetCode 328. Odd Even Linked List
; struct ListNode *oddEvenList(struct ListNode *head)
;
; 双指针把奇数位、偶数位各自串成一条链，再把偶数链接到奇数链尾部。

default rel

section .text

global oddEvenList
oddEvenList:
    push    rbx
    test    rdi, rdi
    jz      .ret_head
    mov     rax, [rdi + 8]
    test    rax, rax
    jnz     .two
    mov     rax, rdi
    jmp     .ret_head
.two:
    mov     r8, rdi
    mov     r9, rax
.loop:
    mov     rcx, [r9 + 8]
    mov     [r8 + 8], rcx
    test    rcx, rcx
    jz      .link
    mov     r8, rcx
    mov     rdx, [r8 + 8]
    mov     [r9 + 8], rdx
    test    rdx, rdx
    jz      .link
    mov     r9, rdx
    jmp     .loop
.link:
    mov     [r8 + 8], rax
    mov     rax, rdi
.ret_head:
    pop     rbx
    ret