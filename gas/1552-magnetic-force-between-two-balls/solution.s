# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1552. Magnetic Force Between Two Balls
    # int maxDistance(int* position, int positionSize, int m)
    #
    # 排序后二分最小磁力 d，判定能否放下 m 个球。
    .text
cmp1552:
    movl (%rdi), %eax
    movl (%rsi), %edx
    cmpl %edx, %eax
    jl .Lcmp1552lt
    jg .Lcmp1552gt
    xorl %eax, %eax
    ret
.Lcmp1552lt:
    movl $-1, %eax
    ret
.Lcmp1552gt:
    movl $1, %eax
    ret
    .globl maxDistance
maxDistance:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d  # n
    movl %edx, %r13d  # m
    movq %rbx, %rdi
    movslq %r12d, %rsi
    movl $4, %edx
    leaq cmp1552(%rip), %rcx
    call qsort@PLT
    movl $1, %r14d  # lo = 1
    movslq %r12d, %rax
    movl -4(%rbx,%rax,4), %eax
    subl (%rbx), %eax
    movl %eax, %r15d  # hi
.LmaxDistancebs:
    cmpl %r15d, %r14d
    jge .LmaxDistancebsd
    movl %r14d, %eax
    addl %r15d, %eax
    incl %eax
    shrl $1, %eax  # mid（向上取整）
    # 判定：贪心放球
    movl $1, %r8d  # 已放数量
    movl (%rbx), %r9d  # 上一个位置
    movl $1, %ecx
.LmaxDistancech:
    cmpl %r12d, %ecx
    jge .LmaxDistancechd
    cmpl %r13d, %r8d
    jge .LmaxDistancechd
    movslq %ecx, %rdx
    movl (%rbx,%rdx,4), %edx
    movl %edx, %esi
    subl %r9d, %esi
    cmpl %eax, %esi
    jl .LmaxDistancechn
    movl %edx, %r9d
    incl %r8d
.LmaxDistancechn:
    incl %ecx
    jmp .LmaxDistancech
.LmaxDistancechd:
    cmpl %r13d, %r8d
    jl .LmaxDistancelow
    movl %eax, %r14d
    jmp .LmaxDistancebs
.LmaxDistancelow:
    leal -1(%eax), %r15d
    jmp .LmaxDistancebs
.LmaxDistancebsd:
    movl %r14d, %eax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

