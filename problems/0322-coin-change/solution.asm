; LeetCode 322. Coin Change
; int coinChange(int *coins, int coinsSize, int amount)
; 一维完全背包 DP。
;
; System V AMD64 ABI: rdi = coins, esi = n, edx = amount

default rel

section .bss
align 8
cc_dp:
    resd 10001

section .text
global coinChange
coinChange:
    lea     r8, [rel cc_dp]
    mov     dword [r8], 0
    mov     ecx, 1
.init:
    cmp     ecx, edx
    jg      .coins_setup
    mov     dword [r8 + rcx * 4], 100000000
    inc     ecx
    jmp     .init
.coins_setup:
    xor     ecx, ecx
.coin:
    cmp     ecx, esi
    jge     .done
    mov     r9d, dword [rdi + rcx * 4]
    mov     r10d, r9d
.cell:
    cmp     r10d, edx
    jg      .next_coin
    mov     eax, r10d
    sub     eax, r9d
    mov     r11d, dword [r8 + rax * 4]
    inc     r11d
    cmp     r11d, dword [r8 + r10 * 4]
    jge     .cell_next
    mov     dword [r8 + r10 * 4], r11d
.cell_next:
    inc     r10d
    jmp     .cell
.next_coin:
    inc     ecx
    jmp     .coin
.done:
    mov     eax, dword [r8 + rdx * 4]
    cmp     eax, 100000000
    jl      .out
    mov     eax, -1
.out:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
