# LeetCode 110. Balanced Binary Tree
# bool isBalanced(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, 返回值 al
# 后序递归返回高度，失衡时返回 -1 作为标记

    .text
    .globl  isBalanced
    .type   isBalanced, @function
isBalanced:
    subq    $8, %rsp
    call    .Lbal_height
    addq    $8, %rsp
    cmpl    $0, %eax
    setge   %al
    movzbl  %al, %eax
    ret
    .size   isBalanced, .-isBalanced

.Lbal_height:
    testq   %rdi, %rdi
    jz      .Lbal_zero
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    movq    %rdi, %rbx
    movq    8(%rbx), %rdi
    call    .Lbal_height
    movl    %eax, %r12d
    cmpl    $0, %r12d
    jl      .Lbal_bad
    movq    16(%rbx), %rdi
    call    .Lbal_height
    cmpl    $0, %eax
    jl      .Lbal_bad
    movl    %r12d, %ecx
    subl    %eax, %ecx              # left - right
    movl    %ecx, %edx
    sarl    $31, %edx               # 符号位
    xorl    %edx, %ecx
    subl    %edx, %ecx              # 取绝对值
    cmpl    $1, %ecx
    jg      .Lbal_bad
    cmpl    %eax, %r12d
    jle     .Lbal_keep
    movl    %r12d, %eax
.Lbal_keep:
    incl    %eax
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
.Lbal_bad:
    movl    $-1, %eax
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
.Lbal_zero:
    xorl    %eax, %eax
    ret

    .section .note.GNU-stack,"",@progbits