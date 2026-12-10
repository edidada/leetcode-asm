# LeetCode 226. Invert Binary Tree
# struct TreeNode *invertTree(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, 返回值 rax
# 递归交换左右子树（val 0、left 8、right 16）

    .text
    .globl  invertTree
    .type   invertTree, @function
invertTree:
    testq   %rdi, %rdi
    jz      .Lit_null
    pushq   %rbx
    movq    %rdi, %rbx
    movq    8(%rbx), %rax
    movq    16(%rbx), %rdx
    movq    %rdx, 8(%rbx)           # 交换左右子树
    movq    %rax, 16(%rbx)
    movq    8(%rbx), %rdi
    call    invertTree
    movq    16(%rbx), %rdi
    call    invertTree
    movq    %rbx, %rax
    popq    %rbx
    ret
.Lit_null:
    xorl    %eax, %eax
    ret
    .size   invertTree, .-invertTree

    .section .note.GNU-stack,"",@progbits