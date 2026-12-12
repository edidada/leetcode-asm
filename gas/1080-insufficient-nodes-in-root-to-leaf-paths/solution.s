# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1080. Insufficient Nodes in Root to Leaf Paths
    # struct TreeNode* sufficientSubset(struct TreeNode* root, int limit)
    #
    # 后序遍历：dfs(node, remain) 表示"还要再凑 remain 才能达到 limit"。
    # 叶子节点留下来当且仅当 node->val >= remain；
    # 内部节点只要还剩一个孩子就留下，两个孩子都被剪掉就整棵剪掉。
    .text
    .globl sufficientSubset
sufficientSubset:
    pushq %rbx
    pushq %r12
    movl %esi, %r12d
    call ss_dfs
    popq %r12
    popq %rbx
    ret
    # struct TreeNode* ss_dfs(struct TreeNode* node, int remain)
ss_dfs:
    pushq %rbx
    pushq %r12
    pushq %r13
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    xorl %r13d, %r13d
    testq %rbx, %rbx
    jnz .Lss_dfsnz
    movl $0, %r13d
    jmp .Lss_dfsend
.Lss_dfsnz:
    movq 8(%rbx), %rax
    orq 16(%rbx), %rax
    jnz .Lss_dfsinner
    movl (%rbx), %eax
    cmpl %r12d, %eax
    jge .Lss_dfskeep
    xorl %r13d, %r13d
    jmp .Lss_dfsend
.Lss_dfskeep:
    movq %rbx, %r13
    jmp .Lss_dfsend
.Lss_dfsinner:
    movl %r12d, %esi
    subl (%rbx), %esi
    movq 8(%rbx), %rdi
    call ss_dfs
    movq %rax, 8(%rbx)
    movl %r12d, %esi
    subl (%rbx), %esi
    movq 16(%rbx), %rdi
    call ss_dfs
    movq %rax, 16(%rbx)
    movq 8(%rbx), %rax
    orq 16(%rbx), %rax
    jz .Lss_dfsdead
    movq %rbx, %r13
    jmp .Lss_dfsend
.Lss_dfsdead:
    xorl %r13d, %r13d
.Lss_dfsend:
    movq %r13, %rax
    addq $8, %rsp
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

