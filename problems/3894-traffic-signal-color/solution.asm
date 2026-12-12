; LeetCode 3894. Traffic Signal Color
; char *trafficSignal(int timer)
; 直接按三档判定：0 绿、30 橙、30< t <=90 红，其余非法。
;
; System V AMD64 ABI: edi = timer

default rel

section .rodata
ts_green:   db "Green", 0
ts_orange:  db "Orange", 0
ts_red:     db "Red", 0
ts_invalid: db "Invalid", 0

section .text
global trafficSignal
trafficSignal:
    test    edi, edi
    jz      .green
    cmp     edi, 30
    je      .orange
    jle     .bad
    cmp     edi, 90
    jg      .bad
    lea     rax, [rel ts_red]
    ret
.green:
    lea     rax, [rel ts_green]
    ret
.orange:
    lea     rax, [rel ts_orange]
    ret
.bad:
    lea     rax, [rel ts_invalid]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits