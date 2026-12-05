; LeetCode 2235. Add Two Integers
; int sum(int num1, int num2)
;
; System V AMD64 ABI: edi = num1, esi = num2, 返回值 eax

default rel

section .text
global sum
sum:
    mov     eax, edi
    add     eax, esi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
