# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1011. Capacity To Ship Packages Within D Days
    # int shipWithinDays(int* weights, int weightsSize, int days)
    #
    # 答案单调，二分船载重：下界为最大单件，上界为总重。
    .text
    .globl shipWithinDays
shipWithinDays:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    xorl %r14d, %r14d
    xorl %r15d, %r15d
    xorl %ecx, %ecx
.LshipWithinDayssm:
    cmpl %r12d, %ecx
    jge .LshipWithinDayssmd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    addl %eax, %r15d
    cmpl %r14d, %eax
    jle .LshipWithinDaysn
    movl %eax, %r14d
.LshipWithinDaysn:
    incl %ecx
    jmp .LshipWithinDayssm
.LshipWithinDayssmd:
.LshipWithinDaysbl:
    cmpl %r15d, %r14d
    jge .LshipWithinDaysbld
    movl %r14d, %eax
    addl %r15d, %eax
    shrl $1, %eax
    movl %eax, %ebp
    movl $1, %r8d
    xorl %r9d, %r9d
    xorl %ecx, %ecx
.LshipWithinDaysfs:
    cmpl %r12d, %ecx
    jge .LshipWithinDaysfsd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    addl %eax, %r9d
    cmpl %ebp, %r9d
    jle .LshipWithinDaysfsn
    incl %r8d
    movl %eax, %r9d
.LshipWithinDaysfsn:
    incl %ecx
    jmp .LshipWithinDaysfs
.LshipWithinDaysfsd:
    cmpl %r13d, %r8d
    jg .LshipWithinDayslow
    movl %ebp, %r15d
    jmp .LshipWithinDaysbl
.LshipWithinDayslow:
    leal 1(%rbp), %r14d
    jmp .LshipWithinDaysbl
.LshipWithinDaysbld:
    movl %r14d, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

