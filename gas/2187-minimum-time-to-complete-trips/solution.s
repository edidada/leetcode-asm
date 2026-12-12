# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2187. Minimum Time to Complete Trips
    # long long minimumTime(int* time, int timeSize, int totalTrips)
    #
    # 二分时间 t：总班次 = Σ t / time[i]，判断是否 >= totalTrips。
    .text
    .globl minimumTime
minimumTime:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx
    movl %esi, %r12d  # m
    movslq %edx, %r13  # totalTrips
    # hi = min(time) * totalTrips
    movslq (%rbx), %r14  # min time
    movl $1, %ecx
.LminimumTimemn:
    cmpl %r12d, %ecx
    jge .LminimumTimemnd
    movslq %ecx, %rax
    movslq (%rbx,%rax,4), %rdx
    cmpq %r14, %rdx
    jge .LminimumTimenxt
    movq %rdx, %r14
.LminimumTimenxt:
    incl %ecx
    jmp .LminimumTimemn
.LminimumTimemnd:
    imulq %r13, %r14  # hi
    movq $1, %r15  # lo
.LminimumTimebs:
    cmpq %r14, %r15
    jge .LminimumTimebsd
    movq %r15, %rax
    addq %r14, %rax
    shrq $1, %rax  # mid
    xorq %r8, %r8
    xorl %ecx, %ecx
.LminimumTimechk:
    cmpl %r12d, %ecx
    jge .LminimumTimechkd
    movslq %ecx, %rdx
    movslq (%rbx,%rdx,4), %r9
    movq %rax, %r10
    xorl %edx, %edx
    divq %r9  # rax / time[i]
    addq %rax, %r8
    movq %r10, %rax
    incl %ecx
    jmp .LminimumTimechk
.LminimumTimechkd:
    cmpq %r13, %r8
    jge .LminimumTimelower
    movq %rax, %r15
    incq %r15
    jmp .LminimumTimebs
.LminimumTimelower:
    movq %rax, %r14
    jmp .LminimumTimebs
.LminimumTimebsd:
    movq %r15, %rax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

