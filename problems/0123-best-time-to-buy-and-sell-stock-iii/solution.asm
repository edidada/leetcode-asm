; LeetCode 123. Best Time to Buy and Sell Stock III
; int maxProfit3(int *prices, int pricesSize)
; 四状态滚动 DP。
;
; System V AMD64 ABI: rdi = prices, esi = n

default rel

section .text
global maxProfit3
maxProfit3:
    test    esi, esi
    jz      .zero
    mov     r8d, dword [rdi]
    neg     r8d
    xor     r9d, r9d
    mov     r10d, -100000000
    xor     r11d, r11d
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx * 4]
    mov     eax, edx
    neg     eax
    cmp     eax, r8d
    jle     .b1
    mov     r8d, eax
.b1:
    mov     eax, r8d
    add     eax, edx
    cmp     eax, r9d
    jle     .s1
    mov     r9d, eax
.s1:
    mov     eax, r9d
    sub     eax, edx
    cmp     eax, r10d
    jle     .b2
    mov     r10d, eax
.b2:
    mov     eax, r10d
    add     eax, edx
    cmp     eax, r11d
    jle     .next
    mov     r11d, eax
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r11d
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
