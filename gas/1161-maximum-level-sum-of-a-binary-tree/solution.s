# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1161. Maximum Level Sum of a Binary Tree
    # int maxLevelSum(struct TreeNode* root)
    #
    # 层序遍历：每层累加节点值，记录和最大的一层（并列取层号最小）。
    .bss
    .balign 8
mls_q:
    .zero 10005 * 8
    .text
    .globl maxLevelSum
maxLevelSum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    leaq mls_q(%rip), %rbx
    movq %rdi, (%rbx)
    movl $1, %r12d
    xorl %r13d, %r13d
    movq $-9223372036854775808, %r14
    xorl %r15d, %r15d
    movl $1, %ebp
.LmaxLevelSumlevel:
    cmpl %r12d, %r13d
    jge .LmaxLevelSumdone
    xorl %ecx, %ecx
    movl %r12d, %r8d
.LmaxLevelSumsum:
    cmpl %r8d, %r13d
    jge .LmaxLevelSumsumd
    movslq %r13d, %rax
    movq (%rbx,%rax,8), %rax
    movslq (%rax), %rdx
    addq %rdx, %rcx
    movq 8(%rax), %r9
    testq %r9, %r9
    jz .LmaxLevelSumn1
    movslq %r12d, %rdx
    movq %r9, (%rbx,%rdx,8)
    incl %r12d
.LmaxLevelSumn1:
    movq 16(%rax), %r9
    testq %r9, %r9
    jz .LmaxLevelSumn2
    movslq %r12d, %rdx
    movq %r9, (%rbx,%rdx,8)
    incl %r12d
.LmaxLevelSumn2:
    incl %r13d
    jmp .LmaxLevelSumsum
.LmaxLevelSumsumd:
    cmpq %r14, %rcx
    jle .LmaxLevelSumnext
    movq %rcx, %r14
    movl %ebp, %r15d
.LmaxLevelSumnext:
    incl %ebp
    jmp .LmaxLevelSumlevel
.LmaxLevelSumdone:
    movl %r15d, %eax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

