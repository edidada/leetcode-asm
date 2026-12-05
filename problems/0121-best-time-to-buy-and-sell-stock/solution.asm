; LeetCode 121. Best Time to Buy and Sell Stock
; int maxProfit(int *prices, int pricesSize)
; 维护历史最低价和当前最大利润。
;
; System V AMD64 ABI: rdi = prices, esi = pricesSize, 返回值 eax

default rel

section .text
global maxProfit
maxProfit:
    test    esi, esi
    jle     .zero
    mov     r8d, dword [rdi]        ; minimum price
    xor     eax, eax                ; best profit
    mov     ecx, 1

.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    mov     r9d, edx
    sub     r9d, r8d                ; current profit
    cmp     r9d, eax
    cmovg   eax, r9d
    cmp     edx, r8d
    cmovl   r8d, edx
    inc     ecx
    jmp     .loop

.done:
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
