# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1315. Sum of Nodes with Even-Valued Grandparent
    # int sumEvenGrandparent(struct TreeNode* root)
    #
    # 自上而下 DFS，把「父节点是否偶数」「祖父节点是否偶数」作为参数下传。
    .text
    .globl sumEvenGrandparent
sumEvenGrandparent:
    xorl %esi, %esi  # 父节点偶数
    xorl %edx, %edx  # 祖父节点偶数
    jmp dfs15
    # int dfs15(struct TreeNode* node, int parentEven, int grandEven)
dfs15:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    testq %rbx, %rbx
    jz .Ldfs15zero
    movl %esi, %r12d  # parentEven
    movl %edx, %r13d  # grandEven
    xorl %r14d, %r14d  # 累加
    testl %r13d, %r13d
    jz .Ldfs15skip
    movl (%rbx), %eax
    addl %eax, %r14d
.Ldfs15skip:
    xorl %r15d, %r15d
    movl (%rbx), %eax
    testl $1, %eax
    jnz .Ldfs15odd
    movl $1, %r15d  # 本节点为偶数
.Ldfs15odd:
    movq 8(%rbx), %rdi
    movl %r15d, %esi
    movl %r12d, %edx
    call dfs15
    addl %eax, %r14d
    movq 16(%rbx), %rdi
    movl %r15d, %esi
    movl %r12d, %edx
    call dfs15
    addl %eax, %r14d
    movl %r14d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
.Ldfs15zero:
    xorl %eax, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

