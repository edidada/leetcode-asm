; LeetCode 2224. Minimum Number of Operations to Convert Time
; int convertTime(char *current, char *correct)
; 把两个时间都换算成分钟，差值用 60/15/5/1 贪心分解。
;
; System V AMD64 ABI

default rel

section .text
global convertTime
convertTime:
    movzx   eax, byte [rdi]
    sub     eax, 48
    imul    eax, eax, 10
    movzx   ecx, byte [rdi + 1]
    sub     ecx, 48
    add     eax, ecx
    imul    eax, eax, 60
    movzx   ecx, byte [rdi + 3]
    sub     ecx, 48
    imul    ecx, ecx, 10
    movzx   edx, byte [rdi + 4]
    sub     edx, 48
    add     ecx, edx
    add     eax, ecx
    mov     r8d, eax
    movzx   eax, byte [rsi]
    sub     eax, 48
    imul    eax, eax, 10
    movzx   ecx, byte [rsi + 1]
    sub     ecx, 48
    add     eax, ecx
    imul    eax, eax, 60
    movzx   ecx, byte [rsi + 3]
    sub     ecx, 48
    imul    ecx, ecx, 10
    movzx   edx, byte [rsi + 4]
    sub     edx, 48
    add     ecx, edx
    add     eax, ecx
    sub     eax, r8d
    xor     r9d, r9d
    xor     edx, edx
    mov     ecx, 60
    div     ecx
    add     r9d, eax
    mov     eax, edx
    xor     edx, edx
    mov     ecx, 15
    div     ecx
    add     r9d, eax
    mov     eax, edx
    xor     edx, edx
    mov     ecx, 5
    div     ecx
    add     r9d, eax
    add     r9d, edx
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
