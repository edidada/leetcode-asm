# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1701. Average Waiting Time
    # double averageWaitingTime(int** customers, int customersSize, int* customersColSize)
    #
    # 顺序模拟，维护厨师空闲时刻。
    .text
    .globl averageWaitingTime
averageWaitingTime:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    xorq %r13, %r13  # 当前空闲时刻
    xorq %r14, %r14  # 等待总时长
    xorl %ecx, %ecx
.LaverageWaitingTimel:
    cmpl %r12d, %ecx
    jge .LaverageWaitingTimeld
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx  # 行指针
    movslq (%rdx), %r8  # 到达
    movslq 4(%rdx), %r9  # 时长
    movq %r13, %r10
    cmpq %r8, %r10
    jge .LaverageWaitingTimest
    movq %r8, %r10
.LaverageWaitingTimest:
    leaq (%r10,%r9,1), %r11  # 结束时刻
    movq %r11, %r13
    subq %r8, %r11
    addq %r11, %r14
    incl %ecx
    jmp .LaverageWaitingTimel
.LaverageWaitingTimeld:
    cvtsi2sdq %r14, $xmm0
    cvtsi2sdl %r12d, $xmm1
    divsd $xmm1, $xmm0
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

