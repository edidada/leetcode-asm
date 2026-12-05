; LeetCode 1450. Number of Students Doing Homework at a Given Time
; int busyStudent(int *startTime, int *endTime, int startTimeSize,
;                 int queryTime)
; 统计满足 startTime[i] <= queryTime <= endTime[i] 的学生人数。
;
; System V AMD64 ABI: rdi = startTime, rsi = endTime,
;                     edx = startTimeSize, ecx = queryTime

default rel

section .text
global busyStudent
busyStudent:
    xor     eax, eax                ; count
    xor     r8d, r8d                ; i

.loop:
    cmp     r8d, edx
    jge     .done
    mov     r9d, dword [rdi + r8*4]
    cmp     r9d, ecx
    jg      .next
    mov     r9d, dword [rsi + r8*4]
    cmp     r9d, ecx
    jl      .next
    inc     eax
.next:
    inc     r8d
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
