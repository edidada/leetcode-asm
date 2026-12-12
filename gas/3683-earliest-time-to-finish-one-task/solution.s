# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3683. Earliest Time to Finish One Task
    # int earliestTime(int **tasks, int tasksSize, int *tasksColSize)
    # 每个任务独立完成，完成时间为 start + duration，取最小值。
    #
    # System V AMD64 ABI: rdi = tasks, esi = tasksSize, rdx = tasksColSize
    .text
    .globl earliestTime
earliestTime:
    movl $2147483647, %eax  # earliest = INT_MAX
    xorl %ecx, %ecx  # i = 0
    testl %esi, %esi
    jle .LearliestTimedone
.LearliestTimeloop:
    movq (%rdi,%rcx,8), %r8  # tasks[i]
    movl (%r8), %edx  # start
    addl 4(%r8), %edx  # start + duration
    cmpl %eax, %edx
    jge .LearliestTimeskip
    movl %edx, %eax
.LearliestTimeskip:
    incl %ecx
    cmpl %esi, %ecx
    jl .LearliestTimeloop
.LearliestTimedone:
    ret
    .section .note.GNU-stack,"",@progbits

