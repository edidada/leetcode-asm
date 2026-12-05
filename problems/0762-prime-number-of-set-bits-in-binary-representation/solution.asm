; LeetCode 762. Prime Number of Set Bits in Binary Representation
; int countPrimeSetBits(int left, int right)
; 统计每个数的 1 的个数，用位掩码判断是否为质数（2,3,5,7,11,13,17,19）。
;
; System V AMD64 ABI: edi = left, esi = right, 返回值 eax

default rel

section .text
global countPrimeSetBits
countPrimeSetBits:
    mov     r8d, (1 << 2) | (1 << 3) | (1 << 5) | (1 << 7) | (1 << 11) | (1 << 13) | (1 << 17) | (1 << 19)
    xor     eax, eax                ; answer
    mov     ecx, edi

.loop:
    cmp     ecx, esi
    jg      .done
    mov     edx, ecx
    xor     r9d, r9d

.count_bits:
    test    edx, edx
    jz      .check_prime
    lea     r10d, [rdx - 1]
    and     edx, r10d
    inc     r9d
    jmp     .count_bits

.check_prime:
    bt      r8d, r9d
    jnc     .next
    inc     eax

.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
