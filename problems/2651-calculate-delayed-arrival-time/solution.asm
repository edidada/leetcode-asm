; LeetCode 2651. Calculate Delayed Arrival Time
; int findDelayedArrivalTime(int arrivalTime, int delayedTime)
; 到达时间对 24 取模。
;
; System V AMD64 ABI: edi = arrivalTime, esi = delayedTime, 返回值 eax

default rel

section .text
global findDelayedArrivalTime
findDelayedArrivalTime:
    lea     eax, [rdi + rsi]
    xor     edx, edx
    mov     ecx, 24
    div     ecx
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
