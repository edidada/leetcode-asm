; LeetCode 2413. Smallest Even Multiple
; int smallestEvenMultiple(int n)
; 若 n 为偶数，答案是 n；否则答案是 2n。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global smallestEvenMultiple
smallestEvenMultiple:
    mov     eax, edi
    test    edi, 1
    jz      .done
    add     eax, eax
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
