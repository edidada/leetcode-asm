# LeetCode 222. Count Complete Tree Nodes
# int countNodes(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, 返回值 eax
# 递归计数：1 + 左子树 + 右子树

    .text
    .globl  countNodes
    .type   countNodes, @function
countNodes:
    testq   %rdi, %rdi
    jz      .Lcn2_zero
    pushq   %rbx
    movq    %rdi, %rbx
    movq    8(%rbx), %rdi
    call    countNodes
    movq    16(%rbx), %rdi
    pushq   %rax                    # 暂存左子树结果
    call    countNodes
    popq    %rdx
    addl    %edx, %eax
    incl    %eax
    popq    %rbx
    ret
.Lcn2_zero:
    xorl    %eax, %eax
    ret
    .size   countNodes, .-countNodes

    .section .note.GNU-stack,"",@progbits