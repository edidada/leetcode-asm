; LeetCode 3827. Count Monobit Integers
; int countMonobit(int n)
; 二进制各位相同的数只有 0 以及 2^k - 1，因此答案为 1 + 满足 2^k - 1 <= n 的 k 个数。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global countMonobit
countMonobit:
    movsxd  r8, edi                 ; n
    mov     eax, 1                  ; 0 本身
    mov     r9, 1                   ; 2^k - 1
.loop:
    cmp     r9, r8
    jg      .done
    inc     eax
    lea     r9, [r9 + r9 + 1]       ; 2 * r9 + 1
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits