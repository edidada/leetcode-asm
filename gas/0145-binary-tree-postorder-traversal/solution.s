# LeetCode 145. Binary Tree Postorder Traversal
# int *postorderTraversal(struct TreeNode *root, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, rsi = returnSize
# 递归后序：先左、再右，最后写根

    .text
    .globl  postorderTraversal
    .type   postorderTraversal, @function
postorderTraversal:
    pushq   %rbx
    movq    %rsi, %rbx
    movl    $0, po_idx(%rip)
    call    .Lpo_walk
    movl    po_idx(%rip), %eax
    movl    %eax, (%rbx)
    leaq    po_res(%rip), %rax
    popq    %rbx
    ret
    .size   postorderTraversal, .-postorderTraversal

.Lpo_walk:
    testq   %rdi, %rdi
    jz      .Lpo_ret
    pushq   %rbx
    movq    %rdi, %rbx
    movq    8(%rbx), %rdi
    call    .Lpo_walk
    movq    16(%rbx), %rdi
    call    .Lpo_walk
    movl    po_idx(%rip), %ecx
    leaq    po_res(%rip), %rdx
    movl    (%rbx), %eax
    movl    %eax, (%rdx,%rcx,4)
    incl    %ecx
    movl    %ecx, po_idx(%rip)
    popq    %rbx
.Lpo_ret:
    ret

    .bss
    .align  4
po_res:
    .zero   16384
po_idx:
    .zero   4

    .section .note.GNU-stack,"",@progbits