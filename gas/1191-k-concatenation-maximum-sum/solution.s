# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1191. K-Concatenation Maximum Sum
    # int kConcatenationMaxSum(int* arr, int n, int k)
    #
    # 记 sum 为数组总和，best1 为单份数组的最大子段和，best2 为两份拼起来的最大子段和。
    # k == 1 时答案就是 best1；k >= 2 时若 sum > 0，可以吃满中间 (k-2) 份，
    # 答案 = best2 + (k-2)·sum，否则答案就是 best2。全程对 1e9+7 取模。
    .text
    .globl kConcatenationMaxSum
kConcatenationMaxSum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    xorq %r14, %r14
    xorl %ebp, %ebp
.LkConcatenationMaxSumsub:
    cmpl %r12d, %ebp
    jge .LkConcatenationMaxSumsubd
    movslq %ebp, %rax
    movslq (%rbx,%rax,4), %rcx
    addq %rcx, %r14
    incl %ebp
    jmp .LkConcatenationMaxSumsub
.LkConcatenationMaxSumsubd:
    # best1：单份 Kadane（允许空段）
    xorq %r15, %r15
    xorq %r8, %r8
    xorl %ebp, %ebp
.LkConcatenationMaxSumk1:
    cmpl %r12d, %ebp
    jge .LkConcatenationMaxSumk1d
    movslq %ebp, %rax
    movslq (%rbx,%rax,4), %rcx
    addq %rcx, %r8
    testq %r8, %r8
    jns .LkConcatenationMaxSumk1n
    xorq %r8, %r8
.LkConcatenationMaxSumk1n:
    cmpq %r15, %r8
    jle .LkConcatenationMaxSumk1s
    movq %r8, %r15
.LkConcatenationMaxSumk1s:
    incl %ebp
    jmp .LkConcatenationMaxSumk1
.LkConcatenationMaxSumk1d:
    cmpl $1, %r13d
    jg .LkConcatenationMaxSumtwice
    movq %r15, %rax
    jmp .LkConcatenationMaxSummod
.LkConcatenationMaxSumtwice:
    # best2：两份拼接的最长不超过 2n 的最大子段和
    xorq %r9, %r9
    xorq %r8, %r8
    movl %r12d, %ecx
    addl %r12d, %ecx
    xorl %ebp, %ebp
.LkConcatenationMaxSumk2:
    cmpl %ecx, %ebp
    jge .LkConcatenationMaxSumk2d
    movl %ebp, %eax
    cmpl %r12d, %eax
    jl .LkConcatenationMaxSumk2i
    subl %r12d, %eax
.LkConcatenationMaxSumk2i:
    cdqe 
    movslq (%rbx,%rax,4), %rdx
    addq %rdx, %r8
    testq %r8, %r8
    jns .LkConcatenationMaxSumk2n
    xorq %r8, %r8
.LkConcatenationMaxSumk2n:
    cmpq %r9, %r8
    jle .LkConcatenationMaxSumk2s
    movq %r8, %r9
.LkConcatenationMaxSumk2s:
    incl %ebp
    jmp .LkConcatenationMaxSumk2
.LkConcatenationMaxSumk2d:
    movq %r9, %rax
    testq %r14, %r14
    jle .LkConcatenationMaxSummod
    movq %r13, %rcx
    subq $2, %rcx
    imulq %r14, %rcx
    addq %rcx, %rax
.LkConcatenationMaxSummod:
    movq $1000000007, %rcx
    xorl %edx, %edx
    divq %rcx
    movq %rdx, %rax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

