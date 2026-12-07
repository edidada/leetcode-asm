; LeetCode 397. Integer Replacement
; int integerReplacement(int n)
; 贪心位运算。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global integerReplacement
integerReplacement:
    mov     r8d, edi
    xor     eax, eax
.loop:
    cmp     r8, 1
    je      .done
    test    r8b, 1
    jz      .even
    cmp     r8, 3
    je      .dec
    mov     r9, r8
    and     r9, 3
    cmp     r9, 1
    je      .dec
    inc     r8
    jmp     .step
.dec:
    dec     r8
    jmp     .step
.even:
    shr     r8, 1
.step:
    inc     eax
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
