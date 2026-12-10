# LeetCode 144. Binary Tree Preorder Traversal
# int *preorderTraversal(struct TreeNode *root, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, rsi = returnSize
# 递归前序：先访问根，再左、右

    .text
    .globl  preorderTraversal
    .type   preorderTraversal, @function
preorderTraversal:
    pushq   %rbx
    movq    %rsi, %rbx
    movl    $0, pp_idx(%rip)
    call    .Lpp_walk
    movl    pp_idx(%rip), %eax
    movl    %eax, (%rbx)
    leaq    pp_res(%rip), %rax
    popq    %rbx
    ret
    .size   preorderTraversal, .-preorderTraversal

.Lpp_walk:
    testq   %rdi, %rdi
    jz      .Lpp_ret
    pushq   %rbx
    movq    %rdi, %rbx
    movl    pp_idx(%rip), %ecx
    leaq    pp_res(%rip), %rdx
    movl    (%rbx), %eax
    movl    %eax, (%rdx,%rcx,4)
    incl    %ecx
    movl    %ecx, pp_idx(%rip)
    movq    8(%rbx), %rdi
    call    .Lpp_walk
    movq    16(%rbx), %rdi
    call    .Lpp_walk
    popq    %rbx
.Lpp_ret:
    ret

    .bss
    .align  4
pp_res:
    .zero   16384
pp_idx:
    .zero   4

    .section .note.GNU-stack,"",@progbits