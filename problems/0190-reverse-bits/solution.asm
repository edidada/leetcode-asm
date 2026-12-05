; LeetCode 190. Reverse Bits
; uint32_t reverseBits(uint32_t n)
; 循环 32 次，把输入的最低位依次移到结果的低位。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global reverseBits
reverseBits:
    xor     eax, eax
    mov     ecx, 32

.loop:
    shl     eax, 1
    mov     edx, edi
    and     edx, 1
    or      eax, edx
    shr     edi, 1
    dec     ecx
    jnz     .loop
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
