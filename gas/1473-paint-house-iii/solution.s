# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1473. Paint House III
    # int minCost(int* houses, int housesSize, int** cost, int costSize,
    #             int* costColSize, int m, int n, int target)
    #
    # dp[color][groups] 逐行滚动：同色沿用 dp[c][g]，换色取其它颜色 dp[c'][g-1] 的最小值。
    .bss
prev73:
    .zero 2400 * 4
cur73:
    .zero 2400 * 4
    .text
    .globl minCost
minCost:
    pushq %rbp
    movq %rsp, %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $64, %rsp
    movq %rdi, %rbx  # houses
    movq %rdx, %r12  # cost
    movl %r9d, 8(%rsp)  # m
    movl 16(%rbp), %eax
    movl %eax, (%rsp)  # n
    movl 24(%rbp), %eax
    movl %eax, 4(%rsp)  # target
    leaq prev73(%rip), %r13
    leaq cur73(%rip), %r14
    movl $103, %r8d
    movl (%rsp), %eax
    incl %eax
    imull %eax, %r8d
    movl $1000000000, %r9d
    xorl %ecx, %ecx
.LminCostzi:
    cmpl %r8d, %ecx
    jge .LminCostzid
    movslq %ecx, %rax
    movl %r9d, (%r13,%rax,4)
    movl %r9d, (%r14,%rax,4)
    incl %ecx
    jmp .LminCostzi
.LminCostzid:
    movl (%rbx), %eax
    movl %eax, 36(%rsp)
    movl $1, 16(%rsp)
.LminCostc0:
    movl 16(%rsp), %ecx
    cmpl (%rsp), %ecx
    jg .LminCostc0d
    movl 36(%rsp), %eax
    testl %eax, %eax
    jz .LminCostf0
    cmpl %eax, %ecx
    jne .LminCostc0n
    movl %ecx, %edx
    imull $103, %edx
    addl $1, %edx
    movslq %edx, %rdx
    movl $0, (%r13,%rdx,4)
    jmp .LminCostc0n
.LminCostf0:
    movq (%r12), %rdx
    movslq %ecx, %rax
    movl -4(%rdx,%rax,4), %edx
    movl %ecx, %eax
    imull $103, %eax
    addl $1, %eax
    movslq %eax, %rax
    movl %edx, (%r13,%rax,4)
.LminCostc0n:
    incl 16(%rsp)
    jmp .LminCostc0
.LminCostc0d:
    movl $1, 12(%rsp)
.LminCostrow:
    movl 12(%rsp), %eax
    cmpl 8(%rsp), %eax
    jge .LminCostrowd
    movl $103, %r8d
    movl (%rsp), %eax
    incl %eax
    imull %eax, %r8d
    movl $1000000000, %r9d
    xorl %ecx, %ecx
.LminCostzc:
    cmpl %r8d, %ecx
    jge .LminCostzcd
    movslq %ecx, %rax
    movl %r9d, (%r14,%rax,4)
    incl %ecx
    jmp .LminCostzc
.LminCostzcd:
    movslq 12(%rsp), %rax
    movl (%rbx,%rax,4), %eax
    movl %eax, 36(%rsp)
    movl $1, 16(%rsp)
.LminCostcolx:
    movl 16(%rsp), %ecx
    cmpl (%rsp), %ecx
    jg .LminCostcolxd
    movl 36(%rsp), %eax
    testl %eax, %eax
    jz .LminCostcostfree
    cmpl %eax, %ecx
    jne .LminCostcolxn
    movl $0, 32(%rsp)
    jmp .LminCosthaveadd
.LminCostcostfree:
    movslq 12(%rsp), %rax
    movq (%r12,%rax,8), %rdx
    movslq %ecx, %rax
    movl -4(%rdx,%rax,4), %eax
    movl %eax, 32(%rsp)
.LminCosthaveadd:
    movl $1, 20(%rsp)
.LminCostgrp:
    movl 20(%rsp), %edx
    cmpl 4(%rsp), %edx
    jg .LminCostgrpd
    movl %ecx, %eax
    imull $103, %eax
    addl %edx, %eax
    movslq %eax, %rax
    movl (%r13,%rax,4), %r8d
    movl $1, 24(%rsp)
.LminCostc2:
    movl 24(%rsp), %eax
    cmpl (%rsp), %eax
    jg .LminCostc2d
    cmpl %ecx, %eax
    je .LminCostc2n
    movl %eax, %edx
    imull $103, %edx
    addl 20(%rsp), %edx
    decl %edx
    movslq %edx, %rdx
    movl (%r13,%rdx,4), %edx
    cmpl %r8d, %edx
    jge .LminCostc2n
    movl %edx, %r8d
.LminCostc2n:
    incl 24(%rsp)
    jmp .LminCostc2
.LminCostc2d:
    cmpl $1000000000, %r8d
    jge .LminCostgrpn
    addl 32(%rsp), %r8d
    movl %ecx, %eax
    imull $103, %eax
    addl 20(%rsp), %eax
    movslq %eax, %rax
    movl %r8d, (%r14,%rax,4)
.LminCostgrpn:
    incl 20(%rsp)
    jmp .LminCostgrp
.LminCostgrpd:
.LminCostcolxn:
    incl 16(%rsp)
    jmp .LminCostcolx
.LminCostcolxd:
    movq %r13, %rax
    movq %r14, %r13
    movq %rax, %r14
    incl 12(%rsp)
    jmp .LminCostrow
.LminCostrowd:
    movl $1000000000, %r9d
    movl $1, 16(%rsp)
.LminCostans:
    movl 16(%rsp), %ecx
    cmpl (%rsp), %ecx
    jg .LminCostansd
    movl %ecx, %eax
    imull $103, %eax
    addl 4(%rsp), %eax
    movslq %eax, %rax
    movl (%r13,%rax,4), %eax
    cmpl %r9d, %eax
    jge .LminCostansn
    movl %eax, %r9d
.LminCostansn:
    incl 16(%rsp)
    jmp .LminCostans
.LminCostansd:
    movl %r9d, %eax
    cmpl $1000000000, %eax
    jl .LminCostret
    movl $-1, %eax
.LminCostret:
    addq $64, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

