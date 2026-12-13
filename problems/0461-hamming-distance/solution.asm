; LeetCode 461. Hamming Distance
; int hammingDistance(int x, int y)
;
; 异或后逐位统计 1 的个数。

default rel

section .text

global hammingDistance
hammingDistance:
    mov     ecx, edi
    xor     ecx, esi
    xor     eax, eax
.loop:
    mov     edx, ecx
    and     edx, 1
    add     eax, edx
    shr     ecx, 1
    jnz     .loop
    ret
