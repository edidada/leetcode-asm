# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1362. Closest Divisors
    # int* closestDivisors(int num, int* returnSize)
    #
    # 在 num+1 和 num+2 里分别找最接近的一对因子，取差更小的一组。
    .bss
    .balign 16
out62:
    .zero 2 * 4
    .text
    .globl closestDivisors
closestDivisors:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movl %edi, %r12d  # num
    movq %rsi, %r13  # returnSize
    movl $2, (%r13)
    xorl %r14d, %r14d  # 记录最佳差
    movl $2147483647, %r14d
    leaq out62(%rip), %r15
    movl %r12d, %r8d
    incl %r8d  # k = num+1
    movl $2, %ecx
.LclosestDivisorskk:
    # 找 k 的平方根
    cvtsi2sdl %r8d, $xmm0
    sqrtsd $xmm0, $xmm0
    cvttsd2siq $xmm0, %rbx
.LclosestDivisorssq1:
    movq %rbx, %rax
    incq %rax
    imulq %rax, %rax
    cmpq %r8, %rax
    jle .LclosestDivisorssq1i
    jmp .LclosestDivisorssq2
.LclosestDivisorssq1i:
    incq %rbx
    jmp .LclosestDivisorssq1
.LclosestDivisorssq2:
    movq %rbx, %rax
    imulq %rax, %rax
    cmpq %r8, %rax
    jle .LclosestDivisorssq2d
    decq %rbx
    jmp .LclosestDivisorssq2
.LclosestDivisorssq2d:
    # 从 rbx 往下找因子
.LclosestDivisorsfd:
    cmpq $1, %rbx
    jl .LclosestDivisorsnext
    movq %r8, %rax
    xorl %edx, %edx
    divq %rbx
    testq %rdx, %rdx
    jz .LclosestDivisorsfound
    decq %rbx
    jmp .LclosestDivisorsfd
.LclosestDivisorsfound:
    movq %rax, %r9  # k / d
    movq %r9, %r10
    subq %rbx, %r10  # 差
    cmpl %r14d, %r10d
    jge .LclosestDivisorsnext
    movl %r10d, %r14d
    movl %ebx, (%r15)
    movl %r9d, 4(%r15)
.LclosestDivisorsnext:
    incl %r8d
    decl %ecx
    jnz .LclosestDivisorskk
    movq %r15, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

