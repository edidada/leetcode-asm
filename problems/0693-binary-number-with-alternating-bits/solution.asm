; LeetCode 693. Binary Number with Alternating Bits
; bool hasAlternatingBits(int n)
;
; n 与 n>>1 异或后应全为 1，等价于 x & (x+1) == 0。

default rel

section .text

global hasAlternatingBits
hasAlternatingBits:
    mov     eax, edi
    mov     ecx, edi
    shr     ecx, 1
    xor     eax, ecx
    mov     edx, eax
    inc     edx
    and     eax, edx
    test    eax, eax
    jz      .yes
    xor     eax, eax
    ret
.yes:
    mov     eax, 1
    ret
