# LeetCode 998. Maximum Binary Tree II
# struct TreeNode *insertIntoMaxTree(struct TreeNode *root, int val)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 8
pool998:
    .zero 768
idx998:
    .zero 4

    .text
    .globl  insertIntoMaxTree
    .type   insertIntoMaxTree, @function
insertIntoMaxTree:
    pushq   %rbx
    pushq   %rbp
    movl    %esi, %ebx
    movq    %rdi, %rbp
    cmpl    %ebx, (%rdi)
    jl      .Limt_newroot
    movq    16(%rbp), %rdi
    testq   %rdi, %rdi
    jz      .Limt_attach
    movl    %ebx, %esi
    call    insertIntoMaxTree
    movq    %rax, 16(%rbp)
    movq    %rbp, %rax
    jmp     .Limt_ret
.Limt_attach:
    call    .Limt_mknod
    movq    %rax, 16(%rbp)
    movq    %rbp, %rax
    jmp     .Limt_ret
.Limt_newroot:
    call    .Limt_mknod
    movq    %rbp, 8(%rax)
.Limt_ret:
    popq    %rbp
    popq    %rbx
    ret
.Limt_mknod:
    leaq    pool998(%rip), %rdx
    movl    idx998(%rip), %eax
    imulq   $24, %rax, %rcx
    addq    %rcx, %rdx
    movl    %ebx, (%rdx)
    movq    $0, 8(%rdx)
    movq    $0, 16(%rdx)
    incl    %eax
    movl    %eax, idx998(%rip)
    movq    %rdx, %rax
    ret
    .size   insertIntoMaxTree, .-insertIntoMaxTree

    .section .note.GNU-stack,"",@progbits
