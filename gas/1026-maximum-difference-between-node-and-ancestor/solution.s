# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1026. Maximum Difference Between Node and Ancestor
    # int maxAncestorDiff(struct TreeNode* root)
    #
    # 从根往下 DFS，携带路径上的最小值和最大值；每个节点用 max-min 更新答案。
    .bss
    .balign 4
best:
    .zero 1 * 4
    .text
    .globl maxAncestorDiff
maxAncestorDiff:
    pushq %rbx
    subq $8, %rsp
    movl $0, best(%rip)
    movl (%rdi), %esi
    movl %esi, %edx
    call dfs
    movl best(%rip), %eax
    addq $8, %rsp
    popq %rbx
    ret
    # dfs(rdi=node, esi=mn, edx=mx)
dfs:
    testq %rdi, %rdi
    jz .LmaxAncestorDiffr0
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %ebp
    movl %edx, %r12d
    movl (%rbx), %eax
    cmpl %ebp, %eax
    jge .LmaxAncestorDiffn1
    movl %eax, %ebp
.LmaxAncestorDiffn1:
    cmpl %r12d, %eax
    jle .LmaxAncestorDiffn2
    movl %eax, %r12d
.LmaxAncestorDiffn2:
    movl %r12d, %ecx
    subl %ebp, %ecx
    cmpl best(%rip), %ecx
    jle .LmaxAncestorDiffn3
    movl %ecx, best(%rip)
.LmaxAncestorDiffn3:
    movq 8(%rbx), %r13
    movq 16(%rbx), %r14
    movq %r13, %rdi
    movl %ebp, %esi
    movl %r12d, %edx
    call dfs
    movq %r14, %rdi
    movl %ebp, %esi
    movl %r12d, %edx
    call dfs
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
.LmaxAncestorDiffr0:
    ret
    .section .note.GNU-stack,"",@progbits

