; LeetCode 2365. Task Scheduler II
; long long taskSchedulerII(int *tasks, int tasksSize, long long space)
; 模拟天数。记录每种任务上一次执行的天数 last[task]，
; 当前任务最早只能在 max(day + 1, last[task] + space + 1) 执行。
; 首次出现的任务直接 day + 1。
;
; System V AMD64 ABI: rdi = tasks, esi = tasksSize, rdx = space, 返回值 rax

default rel

section .bss
align 8
tsi_keys:
    resq 262144
tsi_vals:
    resq 262144

section .text
global taskSchedulerII
taskSchedulerII:
    push    rbx
    push    r12
    push    r13
    mov     r12, rdx                ; space
    mov     rbx, rdi
    lea     rdi, [rel tsi_keys]
    xor     eax, eax
    mov     ecx, 262144
    rep stosq
    lea     rdi, [rel tsi_vals]
    mov     ecx, 262144
    rep stosq
    mov     rdi, rbx
    lea     r10, [rel tsi_keys]
    lea     r11, [rel tsi_vals]
    xor     r8d, r8d                ; current day
    xor     r9d, r9d                ; index
.loop:
    cmp     r9d, esi
    jge     .done
    mov     ebx, [rdi + r9*4]       ; task id
    mov     rax, rbx
    mov     rcx, 0x9E3779B97F4A7C15
    imul    rax, rcx
    shr     rax, 40
    and     eax, 262143
    mov     r13d, eax               ; slot
.probe:
    mov     rcx, [r11 + r13*8]      ; last day, 0 means empty
    test    rcx, rcx
    jz      .empty
    cmp     qword [r10 + r13*8], rbx
    je      .found
    inc     r13d
    and     r13d, 262143
    jmp     .probe
.found:
    lea     rax, [r8 + 1]
    lea     rdx, [rcx + 1]
    add     rdx, r12                ; last + space + 1
    cmp     rax, rdx
    cmovl   rax, rdx
    mov     r8, rax
    mov     [r11 + r13*8], r8
    jmp     .next
.empty:
    mov     [r10 + r13*8], rbx
    inc     r8                      ; first occurrence: next day
    mov     [r11 + r13*8], r8
.next:
    inc     r9d
    jmp     .loop
.done:
    mov     rax, r8
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
