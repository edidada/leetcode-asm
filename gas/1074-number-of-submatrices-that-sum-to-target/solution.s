# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1074. Number of Submatrices That Sum to Target
    # int numSubmatrixSumTarget(int** matrix, int matrixSize, int* matrixColSize, int target)
    #
    # 枚举上边界 top，向下累加得到每列的和 colsum[]；此时问题变成
    # "colsum 中和为 target 的连续子数组个数"，用前缀和 + 双重枚举统计。
    # 行数、列数都不超过 100，整体 O(m^2 n^2) 足够。
    .bss
    .balign 4
ns_colsum:
    .zero 128 * 4
ns_pre:
    .zero 132 * 4
    .text
    .globl numSubmatrixSumTarget
numSubmatrixSumTarget:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl (%rdx), %r13d
    movl %ecx, (%rsp)
    xorl %ebp, %ebp
    xorl %r14d, %r14d
.LnumSubmatrixSumTargettop:
    cmpl %r12d, %r14d
    jge .LnumSubmatrixSumTargettopd
    leaq ns_colsum(%rip), %rdi
    xorl %eax, %eax
    movl %r13d, %ecx
    rep stosl
    movl %r14d, %r15d
.LnumSubmatrixSumTargetbot:
    cmpl %r12d, %r15d
    jge .LnumSubmatrixSumTargetbotd
    movslq %r15d, %rax
    movq (%rbx,%rax,8), %rsi
    leaq ns_colsum(%rip), %rdi
    xorl %ecx, %ecx
.LnumSubmatrixSumTargetacc:
    cmpl %r13d, %ecx
    jge .LnumSubmatrixSumTargetaccd
    movslq %ecx, %rax
    movl (%rsi,%rax,4), %edx
    addl %edx, (%rdi,%rax,4)
    incl %ecx
    jmp .LnumSubmatrixSumTargetacc
.LnumSubmatrixSumTargetaccd:
    leaq ns_colsum(%rip), %rsi
    leaq ns_pre(%rip), %rdi
    movl $0, (%rdi)
    xorl %ecx, %ecx
.LnumSubmatrixSumTargetpf:
    cmpl %r13d, %ecx
    jge .LnumSubmatrixSumTargetpfd
    movslq %ecx, %rax
    movl (%rsi,%rax,4), %edx
    movl (%rdi,%rax,4), %r8d
    addl %r8d, %edx
    movl %edx, 4(%rdi,%rax,4)
    incl %ecx
    jmp .LnumSubmatrixSumTargetpf
.LnumSubmatrixSumTargetpfd:
    xorl %r8d, %r8d
.LnumSubmatrixSumTargeti2:
    cmpl %r13d, %r8d
    jge .LnumSubmatrixSumTargeti2d
    movl %r8d, %r9d
    incl %r9d
.LnumSubmatrixSumTargetj2:
    cmpl %r13d, %r9d
    jg .LnumSubmatrixSumTargetj2d
    movslq %r9d, %rax
    movl (%rdi,%rax,4), %edx
    movslq %r8d, %rax
    subl (%rdi,%rax,4), %edx
    cmpl (%rsp), %edx
    jne .LnumSubmatrixSumTargetjn
    incl %ebp
.LnumSubmatrixSumTargetjn:
    incl %r9d
    jmp .LnumSubmatrixSumTargetj2
.LnumSubmatrixSumTargetj2d:
    incl %r8d
    jmp .LnumSubmatrixSumTargeti2
.LnumSubmatrixSumTargeti2d:
    incl %r15d
    jmp .LnumSubmatrixSumTargetbot
.LnumSubmatrixSumTargetbotd:
    incl %r14d
    jmp .LnumSubmatrixSumTargettop
.LnumSubmatrixSumTargettopd:
    movl %ebp, %eax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

