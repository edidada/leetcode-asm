; LeetCode 371. Sum of Two Integers
; int getSum(int a, int b)
; 32 位模 2^32 加法。
;
; System V AMD64 ABI: edi = a, esi = b

default rel

section .text
global getSum
getSum:
    mov     eax, edi
    add     eax, esi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
