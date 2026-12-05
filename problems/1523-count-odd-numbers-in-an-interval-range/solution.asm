; LeetCode 1523. Count Odd Numbers in an Interval Range
; int countOdds(int low, int high)
; [0, high] 中奇数个数为 (high + 1) / 2，[0, low-1] 中奇数个数为 low / 2，
; 两者相减即为 [low, high] 中奇数个数。
;
; System V AMD64 ABI: edi = low, esi = high, 返回值 eax

default rel

section .text
global countOdds
countOdds:
    lea     eax, [rsi + 1]
    sar     eax, 1                  ; (high + 1) / 2
    mov     ecx, edi
    sar     ecx, 1                  ; low / 2
    sub     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
