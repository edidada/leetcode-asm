; LeetCode 461. Hamming Distance
; int hammingDistance(int x, int y)
;
; 异或后统计 1 的个数。

default rel

section .text

global hammingDistance
hammingDistance:
    mov     eax, edi
    xor     eax, esi
    xor     ecx, ecx
.loop:
    test    eax, eax
    jz      .done
    mov     edx, eax
    and     edx, 1
    add     ecx, edx
    shr     eax, 1
    jmp     .loop
.done:
    mov     eax, ecx
    ret