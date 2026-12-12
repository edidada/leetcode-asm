; LeetCode 3871. Count Commas in Range II
; long long countCommas(long long n)
; 与 3870 同一分层计数公式，改用 64 位数值与 10^18 溢出保护。
;
; System V AMD64 ABI: rdi = n

default rel

section .text
global countCommas
countCommas:
    xor     eax, eax
    mov     r8, 1000
.layer:
    cmp     r8, rdi
    jg      .done
    mov     r9, rdi
    sub     r9, r8
    lea     rax, [rax + r9 + 1]
    imul    r8, r8, 1000
    mov     r10, 1000000000000000000
    cmp     r8, r10
    jle     .layer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits