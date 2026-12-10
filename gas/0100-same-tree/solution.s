# LeetCode 100. Same Tree
# bool isSameTree(struct TreeNode *p, struct TreeNode *q)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = p, rsi = q, 返回值 al
# 先比较当前结点值，再递归比较左右子树

    .text
    .globl  isSameTree
    .type   isSameTree, @function
isSameTree:
    cmpq    %rsi, %rdi
    je      .Lst_same               # 同一指针（含同为 NULL）
    testq   %rdi, %rdi
    jz      .Lst_diff
    testq   %rsi, %rsi
    jz      .Lst_diff
    movl    (%rdi), %eax
    cmpl    (%rsi), %eax
    jne     .Lst_diff
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    movq    %rdi, %rbx
    movq    %rsi, %r12
    movq    8(%rbx), %rdi
    movq    8(%r12), %rsi
    call    isSameTree
    testl   %eax, %eax
    jz      .Lst_done
    movq    16(%rbx), %rdi
    movq    16(%r12), %rsi
    call    isSameTree
.Lst_done:
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
.Lst_same:
    movl    $1, %eax
    ret
.Lst_diff:
    xorl    %eax, %eax
    ret
    .size   isSameTree, .-isSameTree

    .section .note.GNU-stack,"",@progbits