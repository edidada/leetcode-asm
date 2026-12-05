; LeetCode 3658. GCD of Odd and Even Sums
; int gcdOfOddEvenSums(int n)
; 前 n 个奇数之和为 n^2，前 n 个偶数之和为 n(n+1)，求二者最大公约数。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global gcdOfOddEvenSums
gcdOfOddEvenSums:
    mov     eax, edi
    imul    eax, eax                ; sumOdd = n^2
    mov     ecx, edi
    inc     ecx
    imul    ecx, edi                ; sumEven = n * (n + 1)

.gcd:
    test    ecx, ecx
    jz      .done
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .gcd

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
