# LeetCode 700. Search in a Binary Search Tree
# struct TreeNode *searchBST(struct TreeNode *root, int val)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 按 BST 性质迭代下探，相等即返回节点，走到空返回 NULL。

    .text
    .globl  searchBST
    .type   searchBST, @function
searchBST:
.Lsb_loop:
    testq   %rdi, %rdi
    jz      .Lsb_nf
    movl    (%rdi), %eax
    cmpl    %esi, %eax
    je      .Lsb_found
    jl      .Lsb_right
    movq    8(%rdi), %rdi
    jmp     .Lsb_loop
.Lsb_right:
    movq    16(%rdi), %rdi
    jmp     .Lsb_loop
.Lsb_found:
    movq    %rdi, %rax
    ret
.Lsb_nf:
    xorl    %eax, %eax
    ret
    .size   searchBST, .-searchBST

    .section .note.GNU-stack,"",@progbits
