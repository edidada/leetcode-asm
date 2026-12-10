# LeetCode 236. Lowest Common Ancestor of a Binary Search Tree
# struct TreeNode *lowestCommonAncestor(struct TreeNode *root,
#                                      struct TreeNode *p, struct TreeNode *q)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, rsi = p, rdx = q, 返回值 rax
# BST 有序性向下收敛，遇到分叉点即为答案

    .text
    .globl  lowestCommonAncestor
    .type   lowestCommonAncestor, @function
lowestCommonAncestor:
.Llca2_loop:
    movl    (%rdi), %r8d            # root->val
    movl    (%rsi), %eax            # p->val
    movl    (%rdx), %ecx            # q->val
    cmpl    %r8d, %eax
    je      .Llca2_found
    cmpl    %r8d, %ecx
    je      .Llca2_found
    cmpl    %r8d, %eax
    jge     .Llca2_chk_high
    cmpl    %r8d, %ecx
    jge     .Llca2_found            # 分叉
    movq    8(%rdi), %rdi
    jmp     .Llca2_loop
.Llca2_chk_high:
    cmpl    %r8d, %ecx
    jle     .Llca2_found
    movq    16(%rdi), %rdi
    jmp     .Llca2_loop
.Llca2_found:
    movq    %rdi, %rax
    ret
    .size   lowestCommonAncestor, .-lowestCommonAncestor

    .section .note.GNU-stack,"",@progbits