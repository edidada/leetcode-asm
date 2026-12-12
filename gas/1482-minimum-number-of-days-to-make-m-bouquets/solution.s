# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1482. Minimum Number of Days to Make m Bouquets
    # int minDays(int* bloomDay, int bloomDaySize, int m, int k)
    #
    # 二分答案：判定函数按顺序贪心数出能扎多少束花。
    .text
    .globl minDays
minDays:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, (%rsp)  # m
    movl %ecx, 4(%rsp)  # k
    movl %edx, %eax
    imulq %rcx, %rax
    cmpq %r12, %rax
    jg .LminDaysneg
    xorl %r13d, %r13d  # 最小值
    movl $2147483647, %r14d  # 最大值
    xorl %ecx, %ecx
.LminDaysmm:
    cmpl %r12d, %ecx
    jge .LminDaysmmd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    cmpl %r13d, %eax
    jge .LminDaysmmn
    movl %eax, %r13d
.LminDaysmmn:
    cmpl %r14d, %eax
    jle .LminDaysmmn2
    movl %eax, %r14d
.LminDaysmmn2:
    incl %ecx
    jmp .LminDaysmm
.LminDaysmmd:
.LminDaysbs:
    cmpl %r14d, %r13d
    jge .LminDaysbsd
    movl %r13d, %eax
    addl %r14d, %eax
    shrl $1, %eax  # mid
    # 判定
    movl $0, %r8d  # 连续花数
    movl $0, %r9d  # 束数
    xorl %ecx, %ecx
.LminDaysch:
    cmpl %r12d, %ecx
    jge .LminDayschd
    movslq %ecx, %rdx
    movl (%rbx,%rdx,4), %edx
    cmpl %eax, %edx
    jg .LminDaysbrk
    incl %r8d
    cmpl 4(%rsp), %r8d
    jl .LminDayschn
    xorl %r8d, %r8d
    incl %r9d
    jmp .LminDayschn
.LminDaysbrk:
    xorl %r8d, %r8d
.LminDayschn:
    incl %ecx
    jmp .LminDaysch
.LminDayschd:
    cmpl (%rsp), %r9d
    jl .LminDayslow
    movl %eax, %r14d
    jmp .LminDaysbs
.LminDayslow:
    leal 1(%eax), %r13d
    jmp .LminDaysbs
.LminDaysbsd:
    movl %r13d, %eax
    jmp .LminDaysret
.LminDaysneg:
    movl $-1, %eax
.LminDaysret:
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

