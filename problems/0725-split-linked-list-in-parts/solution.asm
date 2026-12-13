; LeetCode 725. Split Linked List in Parts
; struct ListNode **splitListToParts(struct ListNode *head, int k, int *returnSize)
;
; 先求长度，前 len%k 段多分一个节点，逐段截断挂到静态指针数组里。

default rel

section .bss
out725: resq 128

section .text

global splitListToParts
splitListToParts:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    xor     ebx, ebx
    mov     rax, r12
.l:
    test    rax, rax
    jz      .ld
    mov     rax, [rax + 8]
    inc     ebx
    jmp     .l
.ld:
    mov     eax, ebx
    xor     edx, edx
    div     r13d
    mov     ebp, eax
    mov     ecx, edx
    lea     r8, [out725]
    mov     r9, r12
    xor     r10d, r10d
.loop:
    cmp     r10d, r13d
    jge     .done
    mov     [r8 + r10*8], r9
    mov     eax, ebp
    cmp     r10d, ecx
    jge     .nos
    inc     eax
.nos:
    mov     r11d, eax
    test    r11d, r11d
    jz      .nextpart
    dec     r11d
.w:
    test    r11d, r11d
    jz      .cut
    mov     r9, [r9 + 8]
    dec     r11d
    jmp     .w
.cut:
    mov     rax, [r9 + 8]
    mov     qword [r9 + 8], 0
    mov     r9, rax
.nextpart:
    inc     r10d
    jmp     .loop
.done:
    mov     [r14], r13d
    lea     rax, [out725]
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
