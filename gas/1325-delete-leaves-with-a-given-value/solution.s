# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1325. Delete Leaves With a Given Value
    # struct TreeNode* removeLeafNodes(struct TreeNode* root, int target)
    #
    # 后序遍历：先处理子树，再判断自身是否变成值为 target 的叶子。
    .text
    .globl removeLeafNodes
removeLeafNodes:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    movl %esi, %r12d
    testq %rbx, %rbx
    jz .LremoveLeafNodesnull
    movq 8(%rbx), %rdi
    movl %r12d, %esi
    call removeLeafNodes
    movq %rax, 8(%rbx)
    movq 16(%rbx), %rdi
    movl %r12d, %esi
    call removeLeafNodes
    movq %rax, 16(%rbx)
    movq 8(%rbx), %rax
    orq 16(%rbx), %rax
    jnz .LremoveLeafNodeskeep
    movl (%rbx), %eax
    cmpl %r12d, %eax
    je .LremoveLeafNodesnull
.LremoveLeafNodeskeep:
    movq %rbx, %rax
    popq %r12
    popq %rbx
    ret
.LremoveLeafNodesnull:
    xorl %eax, %eax
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

