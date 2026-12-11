# LeetCode 2365. Task Scheduler II
# long long taskSchedulerII(int *tasks, int tasksSize, long long space)
# 模拟天数。记录每种任务上一次执行的天数 last[task]，
# 当前任务最早只能在 max(day + 1, last[task] + space + 1) 执行。
# 首次出现的任务直接 day + 1。
#
# System V AMD64 ABI: rdi = tasks, esi = tasksSize, rdx = space, 返回值 rax

    .text
    .globl  taskSchedulerII
    .type   taskSchedulerII, @function
taskSchedulerII:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdx, %r12              # space
    movq    %rdi, %rbx
    leaq    tsi_keys(%rip), %rdi
    xorl    %eax, %eax
    movl    $262144, %ecx
    cld
    rep stosq
    leaq    tsi_vals(%rip), %rdi
    movl    $262144, %ecx
    rep stosq
    movq    %rbx, %rdi
    leaq    tsi_keys(%rip), %r10
    leaq    tsi_vals(%rip), %r11
    xorl    %r8d, %r8d              # current day
    xorl    %r9d, %r9d              # index
.Ltsi_loop:
    cmpl    %esi, %r9d
    jge     .Ltsi_done
    movl    (%rdi,%r9,4), %ebx      # task id
    movq    %rbx, %rax
    movabsq $0x9E3779B97F4A7C15, %rcx
    imulq   %rcx, %rax
    shrq    $40, %rax
    andl    $262143, %eax
    movl    %eax, %r13d             # slot
.Ltsi_probe:
    movq    (%r11,%r13,8), %rcx     # last day, 0 表示空槽
    testq   %rcx, %rcx
    jz      .Ltsi_empty
    cmpq    %rbx, (%r10,%r13,8)
    je      .Ltsi_found
    incl    %r13d
    andl    $262143, %r13d
    jmp     .Ltsi_probe
.Ltsi_found:
    leaq    1(%r8), %rax
    leaq    1(%rcx), %rdx
    addq    %r12, %rdx              # last + space + 1
    cmpq    %rdx, %rax
    cmovlq  %rdx, %rax
    movq    %rax, %r8
    movq    %r8, (%r11,%r13,8)
    jmp     .Ltsi_next
.Ltsi_empty:
    movq    %rbx, (%r10,%r13,8)
    incq    %r8                     # 首次出现：下一天
    movq    %r8, (%r11,%r13,8)
.Ltsi_next:
    incl    %r9d
    jmp     .Ltsi_loop
.Ltsi_done:
    movq    %r8, %rax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   taskSchedulerII, .-taskSchedulerII

    .bss
    .align  8
tsi_keys:
    .zero   2097152
tsi_vals:
    .zero   2097152

    .section .note.GNU-stack,"",@progbits