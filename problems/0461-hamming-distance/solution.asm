; LeetCode 461. Hamming Distance
; int hammingDistance(int x, int y)
; 异或后统计 1 的个数。
;
; System V AMD64 ABI: edi = x, esi = y, 返回值 eax

default rel

section .text
global hammingDistance
hammingDistance:
    xor     edi, esi
    xor     eax, eax

.loop:
    test    edi, edi
    jz      .done
    lea     edx, [rdi - 1]
    and     edi, edx
    inc     eax
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
