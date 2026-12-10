# LeetCode 617. Merge Two Binary Trees
# struct TreeNode *mergeTrees(struct TreeNode *root1, struct TreeNode *root2)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root1, rsi = root2, 返回值 rax
# 两结点都存在则值相加后递归合并子树，否则返回非空的一边

    .text
    .globl  mergeTrees
    .type   mergeTrees, @function
mergeTrees:
    testq   %rdi, %rdi
    jz      .Lmt_return2
    testq   %rsi, %rsi
    jz      .Lmt_return1
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    movq    %rdi, %rbx
    movq    %rsi, %r12
    movl    (%r12), %eax
    addl    %eax, (%rbx)            # 值相加
    movq    8(%rbx), %rdi
    movq    8(%r12), %rsi
    call    mergeTrees
    movq    %rax, 8(%rbx)           # 合并左子树
    movq    16(%rbx), %rdi
    movq    16(%r12), %rsi
    call    mergeTrees
    movq    %rax, 16(%rbx)          # 合并右子树
    movq    %rbx, %rax
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
.Lmt_return2:
    movq    %rsi, %rax
    ret
.Lmt_return1:
    movq    %rdi, %rax
    ret
    .size   mergeTrees, .-mergeTrees

    .section .note.GNU-stack,"",@progbits