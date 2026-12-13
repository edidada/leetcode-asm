# LeetCode 783. Minimum Distance Between BST Nodes
# int minDiffInBST(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 4
prev783:
    .zero 4
best783:
    .zero 4
has783:
    .zero 1

    .text
    .globl  minDiffInBST
    .type   minDiffInBST, @function
minDiffInBST:
    movl    $0x7fffffff, best783(%rip)
    movb    $0, has783(%rip)
    call    .Lmd_in
    movl    best783(%rip), %eax
    ret
.Lmd_in:
    testq   %rdi, %rdi
    jz      .Lmd_r
    pushq   %rdi
    movq    8(%rdi), %rdi
    call    .Lmd_in
    popq    %rdi
    movl    (%rdi), %eax
    cmpb    $0, has783(%rip)
    je      .Lmd_first
    movl    %eax, %edx
    subl    prev783(%rip), %edx
    cmpl    best783(%rip), %edx
    jge     .Lmd_setp
    movl    %edx, best783(%rip)
    jmp     .Lmd_setp
.Lmd_first:
    movb    $1, has783(%rip)
.Lmd_setp:
    movl    %eax, prev783(%rip)
    movq    16(%rdi), %rdi
    call    .Lmd_in
.Lmd_r:
    ret
    .size   minDiffInBST, .-minDiffInBST

    .section .note.GNU-stack,"",@progbits
