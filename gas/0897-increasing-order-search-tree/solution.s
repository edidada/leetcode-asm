# LeetCode 897. Increasing Order Search Tree
# struct TreeNode *increasingBST(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 8
dummy897:
    .zero 24
tail897:
    .zero 8

    .text
    .globl  increasingBST
    .type   increasingBST, @function
increasingBST:
    movl    $0, dummy897(%rip)
    movq    $0, dummy897+8(%rip)
    movq    $0, dummy897+16(%rip)
    leaq    dummy897(%rip), %rax
    movq    %rax, tail897(%rip)
    call    .Lib_in
    movq    dummy897+16(%rip), %rax
    ret
.Lib_in:
    testq   %rdi, %rdi
    jz      .Lib_r
    pushq   %rdi
    movq    8(%rdi), %rdi
    call    .Lib_in
    popq    %rdi
    movq    16(%rdi), %r9
    movq    tail897(%rip), %r8
    movq    %rdi, 16(%r8)
    movq    $0, 8(%rdi)
    movq    $0, 16(%rdi)
    movq    %rdi, tail897(%rip)
    movq    %r9, %rdi
    call    .Lib_in
.Lib_r:
    ret
    .size   increasingBST, .-increasingBST

    .section .note.GNU-stack,"",@progbits
