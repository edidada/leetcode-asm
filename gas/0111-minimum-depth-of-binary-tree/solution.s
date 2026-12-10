# LeetCode 111. Minimum Depth of Binary Tree
# int minDepth(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, 返回值 eax
# 只有一侧子树时取那一侧，两侧都存在时取较小值

    .text
    .globl  minDepth
    .type   minDepth, @function
minDepth:
    testq   %rdi, %rdi
    jz      .Lmind_zero
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    movq    %rdi, %rbx
    movq    8(%rbx), %rax           # left
    movq    16(%rbx), %rcx          # right
    testq   %rax, %rax
    jz      .Lmind_only_right
    testq   %rcx, %rcx
    jz      .Lmind_only_left
    movq    %rax, %rdi
    call    minDepth
    movl    %eax, %r12d
    movq    16(%rbx), %rdi
    call    minDepth
    cmpl    %r12d, %eax
    jl      .Lmind_min_done
    movl    %r12d, %eax
.Lmind_min_done:
    incl    %eax
    jmp     .Lmind_out
.Lmind_only_left:
    movq    %rax, %rdi
    call    minDepth
    incl    %eax
    jmp     .Lmind_out
.Lmind_only_right:
    movq    %rcx, %rdi
    call    minDepth
    incl    %eax
.Lmind_out:
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
.Lmind_zero:
    xorl    %eax, %eax
    ret
    .size   minDepth, .-minDepth

    .section .note.GNU-stack,"",@progbits