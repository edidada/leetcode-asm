; LeetCode 172. Factorial Trailing Zeroes
; int trailingZeroes(int n)
; 尾零个数等于 n/5 + n/25 + n/125 + ...
;
; System V AMD64 ABI

default rel

section .text
global trailingZeroes
trailingZeroes:
    xor     r10d, r10d
    mov     eax, edi
.loop:
    cmp     eax, 0
    jle     .done
    xor     edx, edx
    mov     ecx, 5
    div     ecx
    add     r10d, eax
    jmp     .loop
.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
