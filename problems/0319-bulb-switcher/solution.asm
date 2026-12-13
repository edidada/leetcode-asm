; LeetCode 319. Bulb Switcher
; int bulbSwitch(int n)
;
; 第 i 个灯泡被切换的次数等于 i 的约数个数，只有完全平方数的约数个数为奇数，
; 所以答案就是 floor(sqrt(n))。

default rel

section .text

global bulbSwitch
bulbSwitch:
    xor     eax, eax
    movsxd  rcx, edi
.loop:
    lea     rdx, [rax + 1]
    imul    rdx, rdx
    cmp     rdx, rcx
    jg      .done
    inc     rax
    jmp     .loop
.done:
    ret