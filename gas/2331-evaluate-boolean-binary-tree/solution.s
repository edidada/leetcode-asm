# LeetCode 2331. Evaluate Boolean Binary Tree
# bool evaluateTree(struct TreeNode *root)
# 叶子节点直接返回其布尔值；非叶子节点值为 2 表示 OR、3 表示 AND。
# 节点布局：int val; padding; struct TreeNode *left; struct TreeNode *right。
#
# System V AMD64 ABI: rdi = root, 返回值 al/eax

    .text
    .globl  evaluateTree
    .type   evaluateTree, @function
evaluateTree:
    pushq   %rbx
    movq    %rdi, %rbx
    movl    (%rbx), %eax
    cmpl    $2, %eax
    je      .Let_or_node
    cmpl    $3, %eax
    je      .Let_and_node
    popq    %rbx                    # 叶子：val 为 0 或 1
    ret

.Let_or_node:
    movq    8(%rbx), %rdi
    call    evaluateTree
    testb   %al, %al
    jnz     .Let_true_node
    movq    16(%rbx), %rdi
    call    evaluateTree
    testb   %al, %al
    jnz     .Let_true_node
    xorl    %eax, %eax
    popq    %rbx
    ret

.Let_and_node:
    movq    8(%rbx), %rdi
    call    evaluateTree
    testb   %al, %al
    jz      .Let_false_node
    movq    16(%rbx), %rdi
    call    evaluateTree
    testb   %al, %al
    jz      .Let_false_node
.Let_true_node:
    movl    $1, %eax
    popq    %rbx
    ret

.Let_false_node:
    xorl    %eax, %eax
    popq    %rbx
    ret
    .size   evaluateTree, .-evaluateTree

    .section .note.GNU-stack,"",@progbits