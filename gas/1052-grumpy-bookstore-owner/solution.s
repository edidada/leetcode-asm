# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1052. Grumpy Bookstore Owner
    # int maxSatisfied(int* customers, int customersSize, int* grumpy, int grumpySize, int minutes)
    #
    # 本来就满意的客人直接累加；再用定长窗口找「生效 minutes 分钟」能多挽救多少人。
    .text
    .globl maxSatisfied
maxSatisfied:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %rbp
    movl %r8d, %r13d
    xorl %r14d, %r14d
    xorl %ecx, %ecx
.LmaxSatisfiedb:
    cmpl %r12d, %ecx
    jge .LmaxSatisfiedbd
    movslq %ecx, %rax
    cmpl $0, (%rbp,%rax,4)
    jne .LmaxSatisfiedbn
    addl (%rbx,%rax,4), %r14d
.LmaxSatisfiedbn:
    incl %ecx
    jmp .LmaxSatisfiedb
.LmaxSatisfiedbd:
    xorl %r15d, %r15d
    xorl %ecx, %ecx
.LmaxSatisfiedw:
    cmpl %r13d, %ecx
    jge .LmaxSatisfiedwd
    cmpl %r12d, %ecx
    jge .LmaxSatisfiedwd
    movslq %ecx, %rax
    cmpl $0, (%rbp,%rax,4)
    je .LmaxSatisfiedwn
    addl (%rbx,%rax,4), %r15d
.LmaxSatisfiedwn:
    incl %ecx
    jmp .LmaxSatisfiedw
.LmaxSatisfiedwd:
    movl %r15d, %r8d
    movl %r13d, %ecx
.LmaxSatisfieds:
    cmpl %r12d, %ecx
    jge .LmaxSatisfiedsd
    movslq %ecx, %rax
    cmpl $0, (%rbp,%rax,4)
    je .LmaxSatisfieds1
    addl (%rbx,%rax,4), %r15d
.LmaxSatisfieds1:
    movl %ecx, %eax
    subl %r13d, %eax
    movslq %eax, %rax
    cmpl $0, (%rbp,%rax,4)
    je .LmaxSatisfieds2
    subl (%rbx,%rax,4), %r15d
.LmaxSatisfieds2:
    cmpl %r8d, %r15d
    jle .LmaxSatisfieds3
    movl %r15d, %r8d
.LmaxSatisfieds3:
    incl %ecx
    jmp .LmaxSatisfieds
.LmaxSatisfiedsd:
    movl %r14d, %eax
    addl %r8d, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

