# LeetCode 700. Search in a Binary Search Tree
# struct TreeNode *searchBST(struct TreeNode *root, int val)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, esi = val, 返回值 rax
# 利用 BST 性质迭代查找（val 0、left 8、right 16）

    .text
    .globl  searchBST
    .type   searchBST, @function
searchBST:
.Lsb_loop:
    testq   %rdi, %rdi
    jz      .Lsb_done
    movl    (%rdi), %eax
    cmpl    %esi, %eax
    je      .Lsb_done
    jl      .Lsb_right
    movq    8(%rdi), %rdi
    jmp     .Lsb_loop
.Lsb_right:
    movq    16(%rdi), %rdi
    jmp     .Lsb_loop
.Lsb_done:
    movq    %rdi, %rax
    ret
    .size   searchBST, .-searchBST

    .section .note.GNU-stack,"",@progbits