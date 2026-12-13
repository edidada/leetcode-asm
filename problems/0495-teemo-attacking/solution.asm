; LeetCode 495. Teemo Attacking
; int findPoisonedDuration(int *timeSeries, int timeSeriesSize, int duration)
;
; 相邻两次攻击间隔小于 duration 时只累加间隔，否则累加完整 duration。

default rel

section .text

global findPoisonedDuration
findPoisonedDuration:
    test    esi, esi
    jz      .zero
    mov     r9d, edx
    xor     eax, eax
    xor     ecx, ecx
.loop:
    lea     r8d, [rcx + 1]
    cmp     r8d, esi
    jge     .last
    mov     r10d, [rdi + rcx*4 + 4]
    sub     r10d, [rdi + rcx*4]
    cmp     r10d, r9d
    jge     .full
    add     eax, r10d
    jmp     .next
.full:
    add     eax, r9d
    jmp     .next
.last:
    add     eax, r9d
.next:
    inc     ecx
    cmp     ecx, esi
    jl      .loop
    ret
.zero:
    xor     eax, eax
    ret
