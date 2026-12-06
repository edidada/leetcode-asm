; LeetCode 2260. Minimum Consecutive Cards to Pick Up
; int minimumCardPickup(int *cards, int cardsSize)
; 用「上次出现位置」表记录每张牌最近一次出现的下标；
; 再次遇到同一张牌时，用当前下标减去上次下标再加一得到区间长度，
; 取所有区间长度的最小值。用调用代号避免每次清空大数组。
;
; System V AMD64 ABI: rdi = cards, esi = cardsSize, 返回值 eax

default rel

section .bss
align 4
card_last_pos:
    resd 1000001
align 4
card_seen_gen:
    resd 1000001
align 4
card_gen:
    resd 1

section .text
global minimumCardPickup
minimumCardPickup:
    inc     dword [rel card_gen]
    mov     r8d, dword [rel card_gen]   ; 本次调用的代号
    lea     r9, [rel card_last_pos]
    lea     r10, [rel card_seen_gen]
    mov     eax, -1                     ; best = 无解
    xor     ecx, ecx                    ; i = 0

.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]    ; card = cards[i]
    cmp     dword [r10 + rdx*4], r8d
    jne     .no_prev
    mov     r11d, ecx
    sub     r11d, dword [r9 + rdx*4]
    inc     r11d                        ; dist = i - last + 1
    cmp     eax, -1
    je      .take
    cmp     r11d, eax
    jge     .no_prev
.take:
    mov     eax, r11d

.no_prev:
    mov     dword [r9 + rdx*4], ecx
    mov     dword [r10 + rdx*4], r8d
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
