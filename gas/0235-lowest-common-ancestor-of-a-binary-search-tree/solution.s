# LeetCode 235. Lowest Common Ancestor of a Binary Search Tree
# struct TreeNode *lowestCommonAncestor(struct TreeNode *root,
#                                      struct TreeNode *p, struct TreeNode *q)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, rsi = p, rdx = q, 返回值 rax
# 利用 BST 有序性迭代下降

    .text
    .globl  lowestCommonAncestor
    .type   lowestCommonAncestor, @function
lowestCommonAncestor:
    movl    (%rsi), %r8d            # p->val
    movl    (%rdx), %r9d            # q->val
.Llca_loop:
    testq   %rdi, %rdi
    jz      .Llca_null
    movl    (%rdi), %eax
    cmpl    %eax, %r8d
    jge     .Llca_p_ge
    cmpl    %eax, %r9d
    jl      .Llca_left              # p、q 都更小
    jmp     .Llca_found
.Llca_p_ge:
    cmpl    %eax, %r9d
    jle     .Llca_found             # p >= root >= q
    cmpl    %eax, %r8d
    jg      .Llca_right             # p、q 都更大
    jmp     .Llca_found
.Llca_left:
    movq    8(%rdi), %rdi
    jmp     .Llca_loop
.Llca_right:
    movq    16(%rdi), %rdi
    jmp     .Llca_loop
.Llca_found:
    movq    %rdi, %rax
    ret
.Llca_null:
    xorl    %eax, %eax
    ret
    .size   lowestCommonAncestor, .-lowestCommonAncestor

    .section .note.GNU-stack,"",@progbits