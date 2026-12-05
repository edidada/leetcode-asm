; LeetCode 342. Power of Four
; bool isPowerOfFour(int n)
; 先判断是否为 2 的幂，再检查 1 是否只出现在偶数位。
;
; System V AMD64 ABI: edi = n, 返回值 al

default rel

section .text
global isPowerOfFour
isPowerOfFour:
    test    edi, edi
    jle     .false
    lea     eax, [rdi - 1]
    test    edi, eax
    jnz     .false
    test    edi, 0x55555555
    setne   al
    movzx   eax, al
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
