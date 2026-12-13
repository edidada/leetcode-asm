; LeetCode 441. Arranging Coins
; int arrangeCoins(int n)
;
; 二分查找最大的 k 使 k*(k+1)/2 <= n，乘积用 64 位避免溢出。

default rel

section .text

global arrangeCoins
arrangeCoins:
    movsxd  rax, edi
    test    rax, rax
    jle     .zero
    mov     rcx, 1
    mov     rdx, rax
.loop:
    cmp     rcx, rdx
    jg      .done
    lea     r8, [rcx + rdx]
    shr     r8, 1
    lea     r9, [r8 + 1]
    imul    r9, r8
    shr     r9, 1
    cmp     r9, rax
    jle     .lo
    lea     rdx, [r8 - 1]
    jmp     .loop
.lo:
    lea     rcx, [r8 + 1]
    jmp     .loop
.done:
    mov     eax, edx
    ret
.zero:
    xor     eax, eax
    ret
