; LeetCode 3986. Number of Elapsed Seconds Between Two Times
; int secondsBetweenTimes(char *startTime, char *endTime)
; 固定格式 "HH:MM:SS"，直接按下标取两位数字换算成秒，差值为负则加一天。
;
; System V AMD64 ABI: rdi = startTime, rsi = endTime

default rel

section .text
; to_sec(rdi) -> eax
to_sec:
    movzx   eax, byte [rdi]
    sub     eax, 48
    imul    eax, eax, 10
    movzx   ecx, byte [rdi + 1]
    sub     ecx, 48
    add     eax, ecx
    imul    eax, eax, 3600
    movzx   ecx, byte [rdi + 3]
    sub     ecx, 48
    imul    ecx, ecx, 10
    movzx   edx, byte [rdi + 4]
    sub     edx, 48
    add     ecx, edx
    imul    ecx, ecx, 60
    add     eax, ecx
    movzx   ecx, byte [rdi + 6]
    sub     ecx, 48
    imul    ecx, ecx, 10
    movzx   edx, byte [rdi + 7]
    sub     edx, 48
    add     ecx, edx
    add     eax, ecx
    ret

global secondsBetweenTimes
secondsBetweenTimes:
    push    rbx
    push    r12
    mov     r12, rsi
    call    to_sec
    mov     ebx, eax
    mov     rdi, r12
    call    to_sec
    sub     eax, ebx
    jns     .done
    add     eax, 86400
.done:
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits