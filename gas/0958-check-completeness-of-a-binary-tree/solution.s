# LeetCode 958. Check Completeness of a Binary Tree
# bool isCompleteTree(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
q958:
    .zero 512*8

    .text
    .globl  isCompleteTree
    .type   isCompleteTree, @function
isCompleteTree:
    leaq    q958(%rip), %r11
    movq    %rdi, (%r11)
    xorl    %r8d, %r8d
    movl    $1, %r9d
    xorl    %r10d, %r10d
.Lcc_loop:
    cmpl    %r9d, %r8d
    jge     .Lcc_yes
    movq    (%r11,%r8,8), %rax
    incl    %r8d
    testq   %rax, %rax
    jz      .Lcc_null
    testl   %r10d, %r10d
    jnz     .Lcc_no
    movq    8(%rax), %rcx
    movq    %rcx, (%r11,%r9,8)
    incl    %r9d
    movq    16(%rax), %rcx
    movq    %rcx, (%r11,%r9,8)
    incl    %r9d
    jmp     .Lcc_loop
.Lcc_null:
    movl    $1, %r10d
    jmp     .Lcc_loop
.Lcc_yes:
    movl    $1, %eax
    ret
.Lcc_no:
    xorl    %eax, %eax
    ret
    .size   isCompleteTree, .-isCompleteTree

    .section .note.GNU-stack,"",@progbits

