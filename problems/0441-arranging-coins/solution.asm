; LeetCode 441. Arranging Coins
; int arrangeCoins(int n)
; 二分查找最大的 k，使得 k * (k + 1) / 2 <= n。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global arrangeCoins
arrangeCoins:
    xor     r8d, r8d                ; lo = 0
    mov     r9d, edi                ; hi = n
    mov     edx, edi                ; n (zero-extended)
    xor     eax, eax

.loop:
    cmp     r8, r9
    jg      .done
    lea     r10, [r8 + r9]
    shr     r10, 1                  ; mid
    lea     r11, [r10 + 1]
    imul    r11, r10
    shr     r11, 1                  ; mid * (mid + 1) / 2
    cmp     r11, rdx
    jg      .too_big
    mov     rax, r10
    lea     r8, [r10 + 1]
    jmp     .loop

.too_big:
    lea     r9, [r10 - 1]
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
