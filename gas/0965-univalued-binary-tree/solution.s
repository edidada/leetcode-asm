# LeetCode 965. Univalued Binary Tree
# bool isUnivalTree(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, 返回值 al
# 显式栈遍历所有结点，检查值是否都等于根值（val 0、left 8、right 16）

    .text
    .globl  isUnivalTree
    .type   isUnivalTree, @function
isUnivalTree:
    testq   %rdi, %rdi
    jz      .Luv_true
    leaq    unival_stack(%rip), %r8
    movq    %rdi, (%r8)
    movl    $1, %ecx                # 栈深
    movl    (%rdi), %esi            # 期望值
.Luv_loop:
    testl   %ecx, %ecx
    jz      .Luv_true
    decl    %ecx
    movq    (%r8,%rcx,8), %rdi
    cmpl    %esi, (%rdi)
    jne     .Luv_false
    movq    8(%rdi), %r9
    testq   %r9, %r9
    jz      .Luv_right
    movq    %r9, (%r8,%rcx,8)
    incl    %ecx
.Luv_right:
    movq    16(%rdi), %r9
    testq   %r9, %r9
    jz      .Luv_loop
    movq    %r9, (%r8,%rcx,8)
    incl    %ecx
    jmp     .Luv_loop
.Luv_true:
    movl    $1, %eax
    ret
.Luv_false:
    xorl    %eax, %eax
    ret
    .size   isUnivalTree, .-isUnivalTree

    .bss
unival_stack:
    .zero   80000

    .section .note.GNU-stack,"",@progbits