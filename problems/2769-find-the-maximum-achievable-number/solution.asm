; LeetCode 2769. Find the Maximum Achievable Number
; int theMaximumAchievableX(int num, int t)
; 每次可以对 x 加 1、对 num 减 1，共 t 次，因此最大值为 num + 2t。
;
; System V AMD64 ABI: edi = num, esi = t, 返回值 eax

default rel

section .text
global theMaximumAchievableX
theMaximumAchievableX:
    mov     eax, edi
    lea     eax, [rax + rsi*2]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
