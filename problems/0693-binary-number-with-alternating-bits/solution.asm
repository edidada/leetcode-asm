; LeetCode 693. Binary Number with Alternating Bits
; bool hasAlternatingBits(int n)
; x = n ^ (n >> 1)，若 x 的二进制位全为 1，则 n 的位是交替的。
;
; System V AMD64 ABI: edi = n, 返回值 al

default rel

section .text
global hasAlternatingBits
hasAlternatingBits:
    mov     eax, edi
    mov     edx, edi
    shr     edx, 1
    xor     eax, edx
    mov     edx, eax
    add     edx, 1
    and     eax, edx
    sete    al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
