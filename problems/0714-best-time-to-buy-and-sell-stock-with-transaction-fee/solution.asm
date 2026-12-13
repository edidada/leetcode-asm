; LeetCode 714. Best Time to Buy and Sell Stock with Transaction Fee
; int maxProfit714(int *prices, int pricesSize, int fee)
;
; 两个状态滚动：hold 表示持仓时的最大收益，cash 表示空仓时的最大收益。

default rel

section .text

global maxProfit714
maxProfit714:
    test    esi, esi
    jle     .zero
    movsxd  r8, dword [rdi]
    neg     r8
    xor     r9, r9
    movsxd  r11, edx
    mov     ecx, 1
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  r10, dword [rdi + rcx*4]
    mov     rax, r8
    add     rax, r10
    sub     rax, r11
    cmp     rax, r9
    jle     .c1
    mov     r9, rax
.c1:
    mov     rax, r9
    sub     rax, r10
    cmp     rax, r8
    jle     .c2
    mov     r8, rax
.c2:
    inc     ecx
    jmp     .loop
.done:
    mov     rax, r9
    ret
.zero:
    xor     eax, eax
    ret
