# LeetCode 2236. Root Equals Sum of Children
# bool checkTree(struct TreeNode *root)
# root->val == root->left->val + root->right->val
#
# TreeNode: val 在偏移 0，left 在偏移 8，right 在偏移 16

    .text
    .globl  checkTree
    .type   checkTree, @function
checkTree:
    movq    8(%rdi), %r8            # left
    movq    16(%rdi), %r9           # right
    movl    (%r8), %eax
    addl    (%r9), %eax
    cmpl    (%rdi), %eax
    sete    %al
    movzbl  %al, %eax
    ret
    .size   checkTree, .-checkTree

    .section .note.GNU-stack,"",@progbits