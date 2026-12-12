# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1288. Remove Covered Intervals
    # int removeCoveredIntervals(int** intervals, int intervalsSize, int* intervalsColSize)
    #
    # 按「起点升序、终点降序」排序，随后扫描：只有终点大于此前最大终点的区间才不被覆盖。
    .bss
    .balign 16
iv88:
    .zero 2000 * 4
    .text
    .globl removeCoveredIntervals
removeCoveredIntervals:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq iv88(%rip), %r13
    xorl %ecx, %ecx
.LremoveCoveredIntervalscp:
    cmpl %r12d, %ecx
    jge .LremoveCoveredIntervalssrt
    movq (%rbx,%rcx,8), %rax
    movl %ecx, %edx
    shll $3, %edx
    movslq %edx, %rdx
    movl (%rax), %r8d
    movl %r8d, (%r13,%rdx,1)
    movl 4(%rax), %r9d
    movl %r9d, 4(%r13,%rdx,1)
    incl %ecx
    jmp .LremoveCoveredIntervalscp
.LremoveCoveredIntervalssrt:
    movl $1, %ebx
.LremoveCoveredIntervalsoi:
    cmpl %r12d, %ebx
    jge .LremoveCoveredIntervalsscan
    movl %ebx, %eax
    shll $3, %eax
    movslq %eax, %rax
    movl (%r13,%rax,1), %r8d
    movl 4(%r13,%rax,1), %r9d
    movl %ebx, %ecx
.LremoveCoveredIntervalspk:
    testl %ecx, %ecx
    jle .LremoveCoveredIntervalspl
    movl %ecx, %edx
    decl %edx
    shll $3, %edx
    movslq %edx, %rdx
    movl (%r13,%rdx,1), %r10d
    movl 4(%r13,%rdx,1), %r11d
    cmpl %r8d, %r10d
    jg .LremoveCoveredIntervalsshift
    jl .LremoveCoveredIntervalspl
    cmpl %r9d, %r11d
    jge .LremoveCoveredIntervalspl
.LremoveCoveredIntervalsshift:
    movl %r10d, (%r13,%rax,1)
    movl %r11d, 4(%r13,%rax,1)
    movl %edx, %eax
    decl %ecx
    jmp .LremoveCoveredIntervalspk
.LremoveCoveredIntervalspl:
    movl %r8d, (%r13,%rax,1)
    movl %r9d, 4(%r13,%rax,1)
    incl %ebx
    jmp .LremoveCoveredIntervalsoi
.LremoveCoveredIntervalsscan:
    movl $-1, %r14d  # 目前最大终点
    xorl %r15d, %r15d  # 计数
    xorl %ecx, %ecx
.LremoveCoveredIntervalssc:
    cmpl %r12d, %ecx
    jge .LremoveCoveredIntervalsdone
    movl %ecx, %eax
    shll $3, %eax
    movslq %eax, %rax
    movl 4(%r13,%rax,1), %r9d
    cmpl %r14d, %r9d
    jle .LremoveCoveredIntervalssn
    incl %r15d
    movl %r9d, %r14d
.LremoveCoveredIntervalssn:
    incl %ecx
    jmp .LremoveCoveredIntervalssc
.LremoveCoveredIntervalsdone:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

