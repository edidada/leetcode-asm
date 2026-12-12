; LeetCode 1015. Smallest Integer Divisible by K
; int smallestRepunitDivByK(int k)
;
; k 含因子 2 或 5 时无解；否则最多试 k 次余数必有循环，逐步求 (r*10+1)%k。

section .text
global smallestRepunitDivByK
smallestRepunitDivByK:
    mov     r11d, edi
    test    r11d, 1
    jz      .bad
    mov     eax, r11d
    xor     edx, edx
    mov     ecx, 5
    div     ecx
    test    edx, edx
    jz      .bad
    xor     r9d, r9d
    mov     r10d, 1
.l:
    cmp     r10d, r11d
    jg      .bad
    imul    r9d, r9d, 10
    inc     r9d
    mov     eax, r9d
    xor     edx, edx
    mov     ecx, r11d
    div     ecx
    mov     r9d, edx
    test    r9d, r9d
    jz      .ok
    inc     r10d
    jmp     .l
.ok:
    mov     eax, r10d
    ret
.bad:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits