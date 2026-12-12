# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1262. Greatest Sum Divisible by Three
    # int maxSumDivThree(int* nums, int numsSize)
    #
    # dp[r] = 当前「模 3 余 r」的最大和（哨兵表示不可达），用临时量保证同时更新。
    .text
    .globl maxSumDivThree
maxSumDivThree:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movl $0, %r8d  # dp0
    movl $-2000000000, %r9d  # dp1
    movl $-2000000000, %r10d  # dp2
    xorl %ecx, %ecx
.LmaxSumDivThreel:
    cmpl %esi, %ecx
    jge .LmaxSumDivThreed
    movl %r8d, %r12d
    movl %r9d, %r13d
    movl %r10d, %ebx
    movl (%rdi,%rcx,4), %r14d  # x
    movl %r14d, %eax
    xorl %edx, %edx
    movl $3, %r11d
    divl %r11d  # edx = x % 3
    testl %edx, %edx
    jz .LmaxSumDivThreem0
    cmpl $1, %edx
    je .LmaxSumDivThreem1
    # m == 2: n0 = t1+x, n1 = t2+x, n2 = t0+x
    movl %r13d, %eax
    addl %r14d, %eax
    cmpl %r8d, %eax
    jle .LmaxSumDivThreem2a
    movl %eax, %r8d
.LmaxSumDivThreem2a:
    movl %ebx, %eax
    addl %r14d, %eax
    cmpl %r9d, %eax
    jle .LmaxSumDivThreem2b
    movl %eax, %r9d
.LmaxSumDivThreem2b:
    movl %r12d, %eax
    addl %r14d, %eax
    cmpl %r10d, %eax
    jle .LmaxSumDivThreen
    movl %eax, %r10d
    jmp .LmaxSumDivThreen
.LmaxSumDivThreem1:
    # m == 1: n1 = t0+x, n2 = t1+x, n0 = t2+x
    movl %r12d, %eax
    addl %r14d, %eax
    cmpl %r9d, %eax
    jle .LmaxSumDivThreem1a
    movl %eax, %r9d
.LmaxSumDivThreem1a:
    movl %r13d, %eax
    addl %r14d, %eax
    cmpl %r10d, %eax
    jle .LmaxSumDivThreem1b
    movl %eax, %r10d
.LmaxSumDivThreem1b:
    movl %ebx, %eax
    addl %r14d, %eax
    cmpl %r8d, %eax
    jle .LmaxSumDivThreen
    movl %eax, %r8d
    jmp .LmaxSumDivThreen
.LmaxSumDivThreem0:
    movl %r12d, %eax
    addl %r14d, %eax
    movl %eax, %r8d
    movl %r13d, %eax
    addl %r14d, %eax
    movl %eax, %r9d
    movl %ebx, %eax
    addl %r14d, %eax
    movl %eax, %r10d
.LmaxSumDivThreen:
    incl %ecx
    jmp .LmaxSumDivThreel
.LmaxSumDivThreed:
    movl %r8d, %eax
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

