; LeetCode 3683. Earliest Time to Finish One Task
; int earliestTime(int **tasks, int tasksSize, int *tasksColSize)
; 每个任务独立完成，完成时间为 start + duration，取最小值。
;
; System V AMD64 ABI: rdi = tasks, esi = tasksSize, rdx = tasksColSize

default rel

section .text
global earliestTime
earliestTime:
    mov     eax, 0x7fffffff         ; earliest = INT_MAX
    xor     ecx, ecx                ; i = 0
    test    esi, esi
    jle     .done

.loop:
    mov     r8, qword [rdi + rcx*8] ; tasks[i]
    mov     edx, dword [r8]         ; start
    add     edx, dword [r8 + 4]     ; start + duration
    cmp     edx, eax
    jge     .skip
    mov     eax, edx

.skip:
    inc     ecx
    cmp     ecx, esi
    jl      .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
