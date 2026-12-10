# LeetCode 938. Range Sum of BST
# int rangeSumBST(struct TreeNode *root, int low, int high)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, esi = low, edx = high
# 利用 BST 性质剪枝：小于 low 只走右子树，大于 high 只走左子树

    .text
    .globl  rangeSumBST
    .type   rangeSumBST, @function
rangeSumBST:
    testq   %rdi, %rdi
    jz      .Lrsb_zero
    movl    (%rdi), %eax
    cmpl    %esi, %eax
    jl      .Lrsb_right
    cmpl    %edx, %eax
    jg      .Lrsb_left
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    subq    $8, %rsp
    movq    %rdi, %rbx
    movl    %eax, %r12d             # 当前值
    movl    %esi, %r13d
    movl    %edx, %ebp
    movq    8(%rbx), %rdi
    movl    %r13d, %esi
    movl    %ebp, %edx
    call    rangeSumBST
    movl    %eax, (%rsp)            # 暂存左子树结果
    movq    16(%rbx), %rdi
    movl    %r13d, %esi
    movl    %ebp, %edx
    call    rangeSumBST
    addl    (%rsp), %eax
    addl    %r12d, %eax
    addq    $8, %rsp
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Lrsb_left:
    movq    8(%rdi), %rdi
    jmp     rangeSumBST
.Lrsb_right:
    movq    16(%rdi), %rdi
    jmp     rangeSumBST
.Lrsb_zero:
    xorl    %eax, %eax
    ret
    .size   rangeSumBST, .-rangeSumBST

    .section .note.GNU-stack,"",@progbits