# LeetCode 94. Binary Tree Inorder Traversal
# int *inorderTraversal(struct TreeNode *root, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, rsi = returnSize
# 递归中序，静态缓冲区 + 静态计数器（TreeNode: val 0, left 8, right 16）

    .text
    .globl  inorderTraversal
    .type   inorderTraversal, @function
inorderTraversal:
    pushq   %rbx
    movq    %rsi, %rbx              # returnSize
    leaq    it_idx(%rip), %rax
    movl    $0, (%rax)
    call    .Lit_walk
    movl    it_idx(%rip), %eax
    movl    %eax, (%rbx)
    leaq    it_res(%rip), %rax
    popq    %rbx
    ret
    .size   inorderTraversal, .-inorderTraversal

.Lit_walk:
    testq   %rdi, %rdi
    jz      .Lit_ret
    pushq   %rbx
    movq    %rdi, %rbx
    movq    8(%rbx), %rdi
    call    .Lit_walk               # 左子树
    leaq    it_idx(%rip), %rax
    movl    (%rax), %ecx
    leaq    it_res(%rip), %rdx
    movl    (%rbx), %edi
    movl    %edi, (%rdx,%rcx,4)
    incl    %ecx
    movl    %ecx, (%rax)
    movq    16(%rbx), %rdi
    call    .Lit_walk               # 右子树
    popq    %rbx
.Lit_ret:
    ret

    .bss
    .align  4
it_res:
    .zero   16384
it_idx:
    .zero   4

    .section .note.GNU-stack,"",@progbits