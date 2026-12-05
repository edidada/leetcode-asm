; LeetCode 2220. Minimum Bit Flips to Convert Number
; int minBitFlips(int start, int goal)
; 异或后二进制中 1 的个数就是需要翻转的位数。
;
; System V AMD64 ABI: edi = start, esi = goal, 返回值 eax

default rel

section .text
global minBitFlips
minBitFlips:
    mov     eax, edi
    xor     eax, esi                ; 不同的位
    xor     ecx, ecx                ; popcount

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

section .note.GNU-stack noalloc noexec nowrite progbits
