# LeetCode 404. Sum of Left Leaves
# int sumOfLeftLeaves(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, 返回值 eax
# 左孩子是叶子时累加其值，否则递归左子树；右子树始终递归

    .text
    .globl  sumOfLeftLeaves
    .type   sumOfLeftLeaves, @function
sumOfLeftLeaves:
    testq   %rdi, %rdi
    jz      .Lsll_zero
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    movq    %rdi, %rbx
    xorl    %r12d, %r12d
    movq    8(%rbx), %rdi           # 左孩子
    testq   %rdi, %rdi
    jz      .Lsll_right
    movq    8(%rdi), %rax
    orq     16(%rdi), %rax
    jnz     .Lsll_left_subtree
    movl    (%rdi), %r12d           # 左孩子就是叶子
    jmp     .Lsll_right
.Lsll_left_subtree:
    call    sumOfLeftLeaves
    movl    %eax, %r12d
.Lsll_right:
    movq    16(%rbx), %rdi
    testq   %rdi, %rdi
    jz      .Lsll_done
    call    sumOfLeftLeaves
    addl    %eax, %r12d
.Lsll_done:
    movl    %r12d, %eax
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
.Lsll_zero:
    xorl    %eax, %eax
    ret
    .size   sumOfLeftLeaves, .-sumOfLeftLeaves

    .section .note.GNU-stack,"",@progbits