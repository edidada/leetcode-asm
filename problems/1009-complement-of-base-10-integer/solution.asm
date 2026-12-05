; LeetCode 1009. Complement of Base 10 Integer
; int bitwiseComplement(int n)
; n = 0 时返回 1；否则构造与最高位等长的全 1 掩码后异或。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global bitwiseComplement
bitwiseComplement:
    mov     eax, edi
    test    eax, eax
    jnz     .complement
    mov     eax, 1
    ret

.complement:
    bsr     ecx, eax
    mov     edx, 1
    shl     edx, cl
    add     edx, edx
    dec     edx
    xor     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
