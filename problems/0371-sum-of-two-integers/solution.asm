; 371. Sum of Two Integers -- 位运算加，不使用 +/-
default rel
section .text
global getSum
getSum:
.loop:
    mov     eax, edi
    and     eax, esi
    shl     eax, 1
    xor     edi, esi
    mov     esi, eax
    test    esi, esi
    jnz     .loop
    mov     eax, edi
    ret