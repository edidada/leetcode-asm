; LeetCode 7. Reverse Integer
; int reverse(int x)
; 用 64 位累加器反转数字，最后检查是否超出 int32 范围。
;
; System V AMD64 ABI: edi = x, 返回值 eax

default rel

section .text
global reverse
reverse:
    movsxd  r8, edi                 ; value = x (64-bit)
    xor     r9d, r9d                ; result = 0
    mov     r10d, 10

.digit_loop:
    test    r8, r8
    jz      .check_range
    mov     rax, r8
    cqo
    idiv    r10                     ; rax = value / 10, rdx = value % 10
    mov     r8, rax
    imul    r9, r9, 10
    add     r9, rdx
    jmp     .digit_loop

.check_range:
    mov     rax, 2147483647
    cmp     r9, rax
    jg      .overflow
    mov     rax, -2147483648
    cmp     r9, rax
    jl      .overflow
    mov     eax, r9d
    ret

.overflow:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
