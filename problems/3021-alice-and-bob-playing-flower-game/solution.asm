; LeetCode 3021. Alice and Bob Playing Flower Game
; long long flowerGame(int n, int m)
; 当且仅当 x 与 y 一奇一偶时 Alice 获胜，统计奇数/偶数个数后相乘。
;
; System V AMD64 ABI: edi = n, esi = m, 返回值 rax

default rel

section .text
global flowerGame
flowerGame:
    mov     eax, edi
    inc     eax
    shr     eax, 1                  ; n 中奇数个数
    mov     r8d, edi
    shr     r8d, 1                  ; n 中偶数个数
    mov     ecx, esi
    inc     ecx
    shr     ecx, 1                  ; m 中奇数个数
    mov     r9d, esi
    shr     r9d, 1                  ; m 中偶数个数

    mov     r10d, eax
    imul    r10, r9                 ; 奇数 n * 偶数 m
    mov     r11d, r8d
    imul    r11, rcx                ; 偶数 n * 奇数 m
    add     r10, r11
    mov     rax, r10
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
