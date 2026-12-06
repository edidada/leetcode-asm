; LeetCode 122. Best Time to Buy and Sell Stock II
; int maxProfit(int *prices, int pricesSize)
; 贪心累加所有相邻上涨的差值，等价于每天都做一次买卖。
;
; System V AMD64 ABI

default rel

section .text
global maxProfit
maxProfit:
    xor     eax, eax
    mov     ecx, 1
.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx * 4]
    mov     r8d, dword [rdi + rcx * 4 - 4]
    cmp     edx, r8d
    jle     .next
    sub     edx, r8d
    add     eax, edx
.next:
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
