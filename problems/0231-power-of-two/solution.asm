; LeetCode 231. Power of Two
; bool isPowerOfTwo(int n)
; n > 0 且 n & (n - 1) == 0。
;
; System V AMD64 ABI: edi = n, 返回值 al

default rel

section .text
global isPowerOfTwo
isPowerOfTwo:
    test    edi, edi
    jle     .false
    lea     eax, [rdi - 1]
    test    edi, eax
    sete    al
    movzx   eax, al
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
