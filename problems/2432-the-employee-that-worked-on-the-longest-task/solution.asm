; LeetCode 2432. The Employee That Worked on the Longest Task
; int hardestWorker(int n, int **logs, int logsSize, int *logsColSize)
; 每条日志为 [employeeId, leaveTime]。任务时长 = 本次 leaveTime - 上次 leaveTime。
; 取时长最大者，时长相同取更小的 employeeId。
;
; System V AMD64 ABI: edi = n, rsi = logs, edx = logsSize, rcx = logsColSize

default rel

section .text
global hardestWorker
hardestWorker:
    xor     r8d, r8d                ; previous leave time
    xor     r9d, r9d                ; best duration
    mov     r10d, 0x7fffffff        ; best employee id
    xor     ecx, ecx                ; index

.loop:
    cmp     ecx, edx
    jge     .done
    mov     r11, qword [rsi + rcx*8]
    mov     eax, dword [r11]        ; employee id
    mov     edi, dword [r11 + 4]    ; leave time

    mov     r11d, edi
    sub     r11d, r8d               ; duration
    mov     r8d, edi                ; prev = leave time

    cmp     r11d, r9d
    jg      .new_best
    jl      .next
    cmp     eax, r10d
    jge     .next                   ; 相同 id 不会出现，但保持稳定

.new_best:
    mov     r9d, r11d
    mov     r10d, eax
.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
