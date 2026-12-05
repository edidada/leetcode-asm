; LeetCode 2798. Number of Employees Who Met the Target
; int numberOfEmployeesWhoMetTarget(int *hours, int hoursSize, int target)
; 统计工作时长大于等于 target 的员工人数。
;
; System V AMD64 ABI: rdi = hours, esi = hoursSize, edx = target

default rel

section .text
global numberOfEmployeesWhoMetTarget
numberOfEmployeesWhoMetTarget:
    xor     eax, eax                ; 计数
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .done
    cmp     dword [rdi + rcx*4], edx
    jl      .skip
    inc     eax
.skip:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
