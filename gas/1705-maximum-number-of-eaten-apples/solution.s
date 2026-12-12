# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1705. Maximum Number of Eaten Apples
    # int eatenApples(int* apples, int* days, int n)
    #
    # 按天模拟，pending[过期日] 记录当天仍可吃的苹果数；指针 cur 只向前推进。
    .bss
pend05:
    .zero 40005 * 4
maxex05:
    .zero 1 * 4
    .text
    .globl eatenApples
eatenApples:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # apples
    movq %rsi, %r12  # days
    movl %edx, %r13d  # n
    leaq pend05(%rip), %r14
    movl $0, maxex05(%rip)
    xorl %ecx, %ecx
.LeatenApplesz:
    cmpl $40005, %ecx
    jge .LeatenAppleszd
    movslq %ecx, %rax
    movl $0, (%r14,%rax,4)
    incl %ecx
    jmp .LeatenApplesz
.LeatenAppleszd:
    movl $1, %ebp  # 天数
    movl $1, %r15d  # 最早可吃的过期日指针
    xorl %r8d, %r8d  # 吃掉的个数
    # 天数上界：n + 最大 days
    movl %r13d, %eax
    addl $20000, %eax
    addl $2, %eax
    movl %eax, -8(%rsp)  # 上界（栈下，仅本地使用，不调用其他函数）
.LeatenApplesloop:
    movl -8(%rsp), %eax
    cmpl %eax, %ebp
    jg .LeatenApplesdone
    # 今天新长出来的苹果：i = day-1
    movl %ebp, %eax
    decl %eax
    cmpl %r13d, %eax
    jge .LeatenApplesnoAdd
    movslq %eax, %rdx
    movl (%rbx,%rdx,4), %r9d  # apples[i]
    testl %r9d, %r9d
    jle .LeatenApplesnoAdd
    movl (%r12,%rdx,4), %r10d  # days[i]
    addl %ebp, %r10d  # 过期日 = day + days[i] - 1
    decl %r10d
    cmpl $40000, %r10d
    jg .LeatenApplesnoAdd
    movslq %r10d, %r10
    addl %r9d, (%r14,%r10,4)
    cmpl maxex05(%rip), %r10d
    jle .LeatenApplesnoAdd
    movl %r10d, maxex05(%rip)
.LeatenApplesnoAdd:
    # 丢弃过期
.LeatenApplesdrops:
    cmpl %ebp, %r15d
    jge .LeatenApplesscan
    movslq %r15d, %rax
    movl $0, (%r14,%rax,4)
    incl %r15d
    jmp .LeatenApplesdrops
.LeatenApplesscan:
.LeatenApplesfind:
    movl maxex05(%rip), %eax
    cmpl %eax, %r15d
    jg .LeatenApplesskip
    movslq %r15d, %rdx
    cmpl $0, (%r14,%rdx,4)
    jne .LeatenAppleseat
    incl %r15d
    jmp .LeatenApplesfind
.LeatenApplesskip:
    incl %ebp
    jmp .LeatenApplesloop
.LeatenAppleseat:
    movslq %r15d, %rdx
    decl (%r14,%rdx,4)
    incl %r8d
    incl %ebp
    jmp .LeatenApplesloop
.LeatenApplesdone:
    movl %r8d, %eax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

