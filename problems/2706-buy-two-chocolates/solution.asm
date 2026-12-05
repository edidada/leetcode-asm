; LeetCode 2706. Buy Two Chocolates
; int buyChoco(int *prices, int pricesSize, int money)
; 找出价格最低的两个巧克力。若买得起，返回剩余的钱；否则返回原来的钱。
;
; System V AMD64 ABI: rdi = prices, esi = pricesSize, edx = money

default rel

section .text
global buyChoco
buyChoco:
    mov     r8d, 0x7fffffff         ; 最小
    mov     r9d, 0x7fffffff         ; 次小
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .check
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, r8d
    jge     .try_second
    mov     r9d, r8d
    mov     r8d, eax
    jmp     .next
.try_second:
    cmp     eax, r9d
    jge     .next
    mov     r9d, eax
.next:
    inc     ecx
    jmp     .loop

.check:
    lea     eax, [r8 + r9]          ; 两个最便宜的价格之和
    cmp     eax, edx
    jg      .not_enough
    mov     ecx, edx
    sub     ecx, eax
    mov     eax, ecx
    ret
.not_enough:
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
