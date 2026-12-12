# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2141. Maximum Running Time of N Computers
    # long long maxRunTime(int n, int* batteries, int batteriesSize)
    #
    # 答案二分：给定 t，可运行总时长 = Σ min(b_i, t)，只需判断是否 >= n*t。
    .text
    .globl maxRunTime
maxRunTime:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movl %edi, %r12d  # n
    movq %rsi, %rbx
    movl %edx, %r13d  # m
    xorq %r14, %r14  # 总和
    xorl %ecx, %ecx
.LmaxRunTimesum:
    cmpl %r13d, %ecx
    jge .LmaxRunTimesumd
    movslq %ecx, %rax
    movslq (%rbx,%rax,4), %rdx
    addq %rdx, %r14
    incl %ecx
    jmp .LmaxRunTimesum
.LmaxRunTimesumd:
    xorq %r15, %r15  # lo = 1
    incq %r15
    movq %r14, %rax
    xorq %rdx, %rdx
    movslq %r12d, %rcx
    divq %rcx  # hi = sum / n
    movq %rax, %rbp
.LmaxRunTimebs:
    cmpq %rbp, %r15
    jg .LmaxRunTimebsd
    movq %r15, %rax
    addq %rbp, %rax
    shrq $1, %rax  # mid
    # 检查 mid
    xorq %r8, %r8  # 可用总量
    xorl %ecx, %ecx
.LmaxRunTimechk:
    cmpl %r13d, %ecx
    jge .LmaxRunTimechkd
    movslq %ecx, %rdx
    movslq (%rbx,%rdx,4), %r9
    cmpq %rax, %r9
    jle .LmaxRunTimeaddv
    movq %rax, %r9
.LmaxRunTimeaddv:
    addq %r9, %r8
    incl %ecx
    jmp .LmaxRunTimechk
.LmaxRunTimechkd:
    movq %rax, %r10
    movslq %r12d, %r11
    imulq %r11, %r10  # need = mid*n
    cmpq %r10, %r8
    jl .LmaxRunTimelower
    movq %rax, %r15
    incq %r15
    jmp .LmaxRunTimebs
.LmaxRunTimelower:
    movq %rax, %rbp
    decq %rbp
    jmp .LmaxRunTimebs
.LmaxRunTimebsd:
    movq %rbp, %rax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

