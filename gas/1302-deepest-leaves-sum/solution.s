# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1302. Deepest Leaves Sum
    # int deepestLeavesSum(struct TreeNode* root)
    #
    # 两趟 DFS：先求最大深度，再累加处于最大深度节点的值。
    .text
    .globl deepestLeavesSum
deepestLeavesSum:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    xorl %esi, %esi
    call depth02
    movl %eax, %r12d
    decl %r12d  # depth02 返回「深度+1」
    movq %rbx, %rdi
    xorl %esi, %esi
    movl %r12d, %edx
    call sum02
    popq %r12
    popq %rbx
    ret
    # int depth02(node, d)
depth02:
    testq %rdi, %rdi
    jz .Ldepth02z
    pushq %rbx
    pushq %r12
    pushq %r13
    movq %rdi, %rbx
    movl %esi, %r12d
    movq 8(%rbx), %rdi
    leal 1(%r12d), %esi
    call depth02
    movl %eax, %r13d
    movq 16(%rbx), %rdi
    leal 1(%r12d), %esi
    call depth02
    cmpl %r13d, %eax
    jge .Ldepth02r
    movl %r13d, %eax
.Ldepth02r:
    popq %r13
    popq %r12
    popq %rbx
    ret
.Ldepth02z:
    movl %esi, %eax
    ret
    # int sum02(node, d, target)
sum02:
    testq %rdi, %rdi
    jz .Lsum02z
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    xorl %r14d, %r14d
    cmpl %r13d, %r12d
    jne .Lsum02ch
    movl (%rbx), %eax
    movl %eax, %r14d
.Lsum02ch:
    movq 8(%rbx), %rdi
    leal 1(%r12d), %esi
    movl %r13d, %edx
    call sum02
    addl %eax, %r14d
    movq 16(%rbx), %rdi
    leal 1(%r12d), %esi
    movl %r13d, %edx
    call sum02
    addl %eax, %r14d
    movl %r14d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
.Lsum02z:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

