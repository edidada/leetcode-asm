; LeetCode 309. Best Time to Buy and Sell Stock with Cooldown
; int maxProfit(int *prices, int pricesSize)
; 三状态滚动 DP。
;
; System V AMD64 ABI: rdi = prices, esi = pricesSize

default rel

section .text
global maxProfit
maxProfit:
    mov     eax, 0xC0000000     ; hold = 很小的负数
    xor     ecx, ecx            ; sold
    xor     edx, edx            ; rest
    xor     r8d, r8d
.loop:
    cmp     r8d, esi
    jge     .done
    mov     r9d, dword [rdi + r8*4]
    mov     r10d, eax
    add     r10d, r9d           ; newSold = hold + p
    mov     r11d, edx
    sub     r11d, r9d           ; rest - p
    cmp     r11d, eax
    jle     .hold_ok
    mov     eax, r11d
.hold_ok:
    cmp     ecx, edx
    jle     .rest_ok
    mov     edx, ecx
.rest_ok:
    mov     ecx, r10d
    inc     r8d
    jmp     .loop
.done:
    mov     eax, ecx
    cmp     eax, edx
    jge     .ret
    mov     eax, edx
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
