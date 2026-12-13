# LeetCode 814. Binary Tree Pruning
# struct TreeNode *pruneTree(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  pruneTree
    .type   pruneTree, @function
pruneTree:
    testq   %rdi, %rdi
    jz      .Lpt_null
    pushq   %rdi
    movq    8(%rdi), %rdi
    call    pruneTree
    popq    %rdi
    movq    %rax, 8(%rdi)
    pushq   %rdi
    movq    16(%rdi), %rdi
    call    pruneTree
    popq    %rdi
    movq    %rax, 16(%rdi)
    cmpl    $0, (%rdi)
    jne     .Lpt_keep
    cmpq    $0, 8(%rdi)
    jne     .Lpt_keep
    cmpq    $0, 16(%rdi)
    jne     .Lpt_keep
    xorl    %eax, %eax
    ret
.Lpt_keep:
    movq    %rdi, %rax
    ret
.Lpt_null:
    xorl    %eax, %eax
    ret
    .size   pruneTree, .-pruneTree

    .section .note.GNU-stack,"",@progbits
