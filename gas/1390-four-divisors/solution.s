# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1390. Four Divisors
    # int sumFourDivisors(int* nums, int numsSize)
    #
    # 对每个数枚举到 sqrt 的因子，正好 4 个就把因子和加上。
    .text
    .globl sumFourDivisors
sumFourDivisors:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    xorl %r13d, %r13d  # 答案
    xorl %r14d, %r14d  # 下标
.LsumFourDivisorsnum:
    cmpl %r12d, %r14d
    jge .LsumFourDivisorsdone
    movslq %r14d, %rax
    movl (%rbx,%rax,4), %r15d  # v
    xorl %r8d, %r8d  # 因子个数
    xorl %r9d, %r9d  # 因子和
    movl $1, %ecx
.LsumFourDivisorsdiv:
    movl %ecx, %eax
    imull %ecx, %eax
    cmpl %r15d, %eax
    jg .LsumFourDivisorsdivd
    movl %r15d, %eax
    xorl %edx, %edx
    divl %ecx
    testl %edx, %edx
    jnz .LsumFourDivisorsdn
    addl %ecx, %r9d
    incl %r8d
    cmpl %ecx, %eax
    je .LsumFourDivisorsdn
    addl %eax, %r9d
    incl %r8d
.LsumFourDivisorsdn:
    cmpl $4, %r8d
    jg .LsumFourDivisorsnext
    incl %ecx
    jmp .LsumFourDivisorsdiv
.LsumFourDivisorsdivd:
    cmpl $4, %r8d
    jne .LsumFourDivisorsnext
    addl %r9d, %r13d
.LsumFourDivisorsnext:
    incl %r14d
    jmp .LsumFourDivisorsnum
.LsumFourDivisorsdone:
    movl %r13d, %eax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

