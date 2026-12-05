; LeetCode 1342. Number of Steps to Reduce a Number to Zero
; int numberOfSteps(int num)
; 偶数除以 2，奇数减 1，统计步数。
;
; System V AMD64 ABI: edi = num, 返回值 eax

default rel

section .text
global numberOfSteps
numberOfSteps:
    xor     eax, eax

.loop:
    test    edi, edi
    jz      .done
    test    edi, 1
    jz      .even
    dec     edi
    jmp     .count

.even:
    shr     edi, 1

.count:
    inc     eax
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
