; LeetCode 495. Teemo Attacking
; int findPoisonedDuration(int *timeSeries, int timeSeriesSize, int duration)

default rel

section .text

global findPoisonedDuration
findPoisonedDuration:
    xor     eax, eax
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  r8, ecx
    mov     r9d, [rdi + r8*4]
    add     eax, edx
    lea     r10d, [rcx + 1]
    cmp     r10d, esi
    jge     .next
    movsxd  r10, r10d
    mov     r11d, [rdi + r10*4]
    sub     r11d, r9d
    cmp     r11d, edx
    jge     .next
    sub     eax, edx
    add     eax, r11d
.next:
    inc     ecx
    jmp     .loop
.done:
    ret