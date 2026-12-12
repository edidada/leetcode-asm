# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1043. Partition Array for Maximum Sum
    # int maxSumAfterPartitioning(int* arr, int arrSize, int k)
    #
    # dp[i] = 前 i 个数的最优解；枚举最后一段的长度 len=1..k，
    # dp[i] = max(dp[i], dp[i-len] + len * max(arr[i-len..i-1]))
    .bss
    .balign 4
pas_dp:
    .zero 512 * 4
    .text
    .globl maxSumAfterPartitioning
maxSumAfterPartitioning:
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
    leaq pas_dp(%rip), %r14
    movl $0, (%r14)
    movl $1, %r8d
.LmaxSumAfterPartitioningi:
    cmpl %r12d, %r8d
    jg .LmaxSumAfterPartitioningid
    xorl %r15d, %r15d
    xorl %ebp, %ebp
    movl $1, %ecx
.LmaxSumAfterPartitioningl:
    cmpl %r13d, %ecx
    jg .LmaxSumAfterPartitioningld
    cmpl %r8d, %ecx
    jg .LmaxSumAfterPartitioningld
    movl %r8d, %eax
    subl %ecx, %eax
    movslq %eax, %rax
    movl (%rbx,%rax,4), %edx
    cmpl %ebp, %edx
    jle .LmaxSumAfterPartitioningnm
    movl %edx, %ebp
.LmaxSumAfterPartitioningnm:
    movl %r8d, %eax
    subl %ecx, %eax
    movslq %eax, %rax
    movl (%r14,%rax,4), %edx
    movl %ebp, %eax
    imull %ecx, %eax
    addl %eax, %edx
    cmpl %r15d, %edx
    jle .LmaxSumAfterPartitioningnx
    movl %edx, %r15d
.LmaxSumAfterPartitioningnx:
    incl %ecx
    jmp .LmaxSumAfterPartitioningl
.LmaxSumAfterPartitioningld:
    movslq %r8d, %rax
    movl %r15d, (%r14,%rax,4)
    incl %r8d
    jmp .LmaxSumAfterPartitioningi
.LmaxSumAfterPartitioningid:
    movslq %r12d, %rax
    movl (%r14,%rax,4), %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

