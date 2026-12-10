# LeetCode 104. Maximum Depth of Binary Tree
# int maxDepth(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, 返回值 eax
# 递归求左右子树深度，返回 1 + max(left, right)

    .text
    .globl  maxDepth
    .type   maxDepth, @function
maxDepth:
    testq   %rdi, %rdi
    jz      .Lmd_zero
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    movq    %rdi, %rbx
    movq    8(%rbx), %rdi           # left
    call    maxDepth
    movl    %eax, %r12d
    movq    16(%rbx), %rdi          # right
    call    maxDepth
    cmpl    %eax, %r12d
    cmovg   %r12d, %eax             # max(left, right)
    incl    %eax
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
.Lmd_zero:
    xorl    %eax, %eax
    ret
    .size   maxDepth, .-maxDepth

    .section .note.GNU-stack,"",@progbits