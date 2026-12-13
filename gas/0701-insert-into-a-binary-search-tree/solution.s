# LeetCode 701. Insert into a Binary Search Tree
# struct TreeNode *insertIntoBST(struct TreeNode *root, int val)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 8
pool701:
    .zero 3*64*8
cnt701:
    .zero 8

    .text
    .globl  insertIntoBST
    .type   insertIntoBST, @function
insertIntoBST:
.Lib_ins:
    testq   %rdi, %rdi
    jz      .Lib_mk
    movl    (%rdi), %eax
    cmpl    %eax, %esi
    jl      .Lib_left
    movq    16(%rdi), %rdx
    testq   %rdx, %rdx
    jz      .Lib_newr
    pushq   %rdi
    movq    %rdx, %rdi
    call    .Lib_ins
    popq    %rdi
    movq    %rdi, %rax
    ret
.Lib_newr:
    pushq   %rdi
    call    .Lib_mk
    popq    %rdi
    movq    %rax, 16(%rdi)
    movq    %rdi, %rax
    ret
.Lib_left:
    movq    8(%rdi), %rdx
    testq   %rdx, %rdx
    jz      .Lib_newl
    pushq   %rdi
    movq    %rdx, %rdi
    call    .Lib_ins
    popq    %rdi
    movq    %rdi, %rax
    ret
.Lib_newl:
    pushq   %rdi
    call    .Lib_mk
    popq    %rdi
    movq    %rax, 8(%rdi)
    movq    %rdi, %rax
    ret
.Lib_mk:
    movq    cnt701(%rip), %rcx
    incq    cnt701(%rip)
    imulq   $24, %rcx, %rcx
    leaq    pool701(%rip), %rax
    addq    %rcx, %rax
    movl    %esi, (%rax)
    movq    $0, 8(%rax)
    movq    $0, 16(%rax)
    ret
    .size   insertIntoBST, .-insertIntoBST

    .section .note.GNU-stack,"",@progbits
