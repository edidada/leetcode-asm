; LeetCode 2. Add Two Numbers
; struct ListNode *addTwoNumbers(struct ListNode *l1, struct ListNode *l2)
; 逐位相加 + 静态结点池。
;
; System V AMD64 ABI: rdi = l1, rsi = l2

default rel

section .bss
align 8
at_dummy:
    resq 2
at_pool:
    resb 16 * 256

section .text
global addTwoNumbers
addTwoNumbers:
    push    rbx
    lea     r8, [rel at_dummy]
    mov     qword [r8 + 8], 0
    mov     r9, r8
    lea     r10, [rel at_pool]
    xor     r11d, r11d
.loop:
    xor     ecx, ecx
    test    rdi, rdi
    jz      .chk2
    mov     ecx, 1
.chk2:
    test    rsi, rsi
    jz      .chk_carry
    or      ecx, 1
.chk_carry:
    test    ecx, ecx
    jnz     .more
    test    r11d, r11d
    jz      .done
.more:
    mov     eax, r11d
    test    rdi, rdi
    jz      .skip1
    add     eax, dword [rdi]
    mov     rdi, qword [rdi + 8]
.skip1:
    test    rsi, rsi
    jz      .skip2
    add     eax, dword [rsi]
    mov     rsi, qword [rsi + 8]
.skip2:
    xor     edx, edx
    cmp     eax, 10
    jl      .store
    mov     edx, 1
    sub     eax, 10
.store:
    mov     r11d, edx
    mov     dword [r10], eax
    mov     qword [r10 + 8], 0
    mov     qword [r9 + 8], r10
    mov     r9, r10
    add     r10, 16
    jmp     .loop
.done:
    mov     rax, qword [r8 + 8]
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
