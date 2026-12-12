# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4056. Number of Intersecting Interval Pairs I
    # int countIntersectingIntervals(int **intervals, int intervalsSize, int *intervalsColSize)
    # 闭区间相交判定：s1 <= e2 且 s2 <= e1，枚举所有 i < j。
    #
    # System V AMD64 ABI: rdi = intervals, esi = n, rdx = colSize
    .text
    .globl countIntersectingIntervals
countIntersectingIntervals:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # intervals
    movl %esi, %r13d  # n
    xorl %r14d, %r14d  # 答案
    xorl %ecx, %ecx  # i
.LcountIntersectingIntervalsouter:
    cmpl %r13d, %ecx
    jge .LcountIntersectingIntervalsdone
    movslq %ecx, %rax
    movq (%r12,%rax,8), %r15  # [s1, e1]
    movl (%r15), %r8d  # s1
    movl 4(%r15), %r9d  # e1
    leal 1(%rcx), %ebx  # j
.LcountIntersectingIntervalsinner:
    cmpl %r13d, %ebx
    jge .LcountIntersectingIntervalsouternext
    movslq %ebx, %rax
    movq (%r12,%rax,8), %rbp  # [s2, e2]
    movl (%rbp), %r10d  # s2
    movl 4(%rbp), %r11d  # e2
    cmpl %r11d, %r8d
    jg .LcountIntersectingIntervalsinnernext  # s1 > e2 不相交
    cmpl %r9d, %r10d
    jg .LcountIntersectingIntervalsinnernext  # s2 > e1 不相交
    incl %r14d
.LcountIntersectingIntervalsinnernext:
    incl %ebx
    jmp .LcountIntersectingIntervalsinner
.LcountIntersectingIntervalsouternext:
    incl %ecx
    jmp .LcountIntersectingIntervalsouter
.LcountIntersectingIntervalsdone:
    movl %r14d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

