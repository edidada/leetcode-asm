# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2735. Collecting Chocolates
    # long long minCost(int* nums, int numsSize, int x)
    #
    # 枚举旋转次数 j：cost = j*x + Σ_i min(cur[i])，其中 cur[i] 逐步吸收 nums[(i+j) % n]。
    .bss
cur2735:
    .zero 1005 * 4
    .text
    .globl minCost
minCost:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d  # x
    leaq cur2735(%rip), %rdi
    xorl %ecx, %ecx
.LminCostcp:
    cmpl %r12d, %ecx
    jge .LminCostcpd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movl %edx, (%rdi,%rax,4)
    incl %ecx
    jmp .LminCostcp
.LminCostcpd:
    movq $-1, %r14  # best
    xorl %r15d, %r15d  # j
.LminCostj:
    cmpl %r12d, %r15d
    jge .LminCostjd
    movl %r15d, %eax
    imull %r13d, %eax
    movslq %eax, %r8
    leaq cur2735(%rip), %rdi
    xorl %ecx, %ecx
.LminCosts:
    cmpl %r12d, %ecx
    jge .LminCostsd
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    movslq %edx, %rdx
    addq %rdx, %r8
    incl %ecx
    jmp .LminCosts
.LminCostsd:
    cmpq $-1, %r14
    je .LminCostupd
    cmpq %r14, %r8
    jge .LminCostnoupd
.LminCostupd:
    movq %r8, %r14
.LminCostnoupd:
    leaq cur2735(%rip), %rdi
    xorl %ecx, %ecx
.LminCostu:
    cmpl %r12d, %ecx
    jge .LminCostud
    movl %ecx, %eax
    addl %r15d, %eax
    incl %eax
    cmpl %r12d, %eax
    jl .LminCostum
    subl %r12d, %eax
.LminCostum:
    movslq %eax, %rax
    movl (%rbx,%rax,4), %edx
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %r10d
    cmpl %r10d, %edx
    jge .LminCostun
    movl %edx, (%rdi,%rax,4)
.LminCostun:
    incl %ecx
    jmp .LminCostu
.LminCostud:
    incl %r15d
    jmp .LminCostj
.LminCostjd:
    movq %r14, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

