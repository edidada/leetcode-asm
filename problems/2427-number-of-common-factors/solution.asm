; LeetCode 2427. Number of Common Factors
; int commonFactors(int a, int b)
; 公因数一定是 gcd(a, b) 的因数，先求 gcd 再枚举其因数个数。
;
; System V AMD64 ABI: edi = a, esi = b, 返回值 eax

default rel

section .text
global commonFactors
commonFactors:
    mov     eax, edi
    mov     ecx, esi
.gcd:
    test    ecx, ecx
    jz      .gcd_done
    xor     edx, edx
    div     ecx                     ; eax = eax / ecx, edx = 余数
    mov     eax, ecx
    mov     ecx, edx
    jmp     .gcd

.gcd_done:
    mov     r10d, eax               ; gcd
    xor     r8d, r8d                ; factor count
    mov     ecx, 1
.loop:
    cmp     ecx, r10d
    jg      .done
    mov     eax, r10d
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .next
    inc     r8d
.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
