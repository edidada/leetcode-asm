# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2188. Minimum Time to Finish the Race
    # int minimumFinishTime(int** tires, int tiresSize, int* tiresColSize,
    #                       int changeTime, int numLaps)
    #
    # best[k]：同一条胎连续跑 k 圈的最短时间（k 到 17 就够，再长必换胎更优）。
    # dp[l] = min(dp[l-k] + changeTime + best[k])，其中 k == l 时无需 changeTime。
    .bss
best8:
    .zero 40 * 8
dp88:
    .zero 1005 * 8
kb88:
    .zero 1 * 4
    .text
    .globl minimumFinishTime
minimumFinishTime:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # tires
    movl %esi, %r12d  # tiresSize
    movl %ecx, %r13d  # changeTime
    movl %r8d, %r14d  # numLaps
    # best[1..18] 初始化为很大值
    leaq best8(%rip), %rdi
    movl $1, %ecx
.LminimumFinishTimeib:
    cmpl $20, %ecx
    jge .LminimumFinishTimeibd
    movslq %ecx, %rax
    movq $4611686018427387903, %rdx
    movq %rdx, (%rdi,%rax,8)
    incl %ecx
    jmp .LminimumFinishTimeib
.LminimumFinishTimeibd:
    # 逐条胎累计
    xorl %r15d, %r15d  # t
.LminimumFinishTimet:
    cmpl %r12d, %r15d
    jge .LminimumFinishTimetd
    movslq %r15d, %rax
    movq (%rbx,%rax,8), %rdx
    movslq (%rdx), %r8  # f
    movslq 4(%rdx), %r9  # r
    movq %r8, %r10  # 当前圈耗时
    xorq %r11, %r11  # 累计
    movl $1, %ecx  # k
.LminimumFinishTimek:
    cmpl $18, %ecx
    jg .LminimumFinishTimetd
    addq %r10, %r11
    # 饱和
    movq $1000000000000000, %rax
    cmpq %rax, %r11
    jle .LminimumFinishTimecmpb
    movq %rax, %r11
.LminimumFinishTimecmpb:
    leaq best8(%rip), %rdi
    movslq %ecx, %rax
    cmpq (%rdi,%rax,8), %r11
    jge .LminimumFinishTimenxk
    movq %r11, (%rdi,%rax,8)
.LminimumFinishTimenxk:
    # r10 *= r，饱和后跳出
    movq $1000000000000000, %rax
    cmpq %rax, %r10
    jge .LminimumFinishTimetd
    imulq %r9, %r10
    incl %ecx
    jmp .LminimumFinishTimek
.LminimumFinishTimetd:
    # dp
    leaq dp88(%rip), %rdi
    movq $0, (%rdi)
    movl $1, %ebp  # l
.LminimumFinishTimel:
    cmpl %r14d, %ebp
    jg .LminimumFinishTimeld
    movq $4611686018427387903, %rax
    movq %rax, (%rdi,%rbp,8)  # dp[l] = INF
    movl $1, %ecx  # k
.LminimumFinishTimekk:
    cmpl %ebp, %ecx
    jg .LminimumFinishTimekkd
    cmpl $18, %ecx
    jg .LminimumFinishTimekkd
    leaq best8(%rip), %r8
    movslq %ecx, %rax
    movq (%r8,%rax,8), %r9  # best[k]
    movq $4611686018427387903, %r10
    cmpq %r10, %r9
    jge .LminimumFinishTimenxk2
    # base = dp[l-k]
    movl %ebp, %eax
    subl %ecx, %eax
    movslq %eax, %rax
    movq (%rdi,%rax,8), %r10
    movq $4611686018427387903, %r11
    cmpq %r11, %r10
    jge .LminimumFinishTimenxk2
    addq %r9, %r10
    cmpl %ebp, %ecx
    je .LminimumFinishTimenoadd
    movslq %r13d, %r11
    addq %r11, %r10
.LminimumFinishTimenoadd:
    movslq %ebp, %rax
    cmpq (%rdi,%rax,8), %r10
    jge .LminimumFinishTimenxk2
    movq %r10, (%rdi,%rax,8)
.LminimumFinishTimenxk2:
    incl %ecx
    jmp .LminimumFinishTimekk
.LminimumFinishTimekkd:
    incl %ebp
    jmp .LminimumFinishTimel
.LminimumFinishTimeld:
    movslq %r14d, %rax
    movl (%rdi,%rax,8), %eax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

