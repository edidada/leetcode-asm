# LeetCode 112. Path Sum
# bool hasPathSum(struct TreeNode *root, int targetSum)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, esi = targetSum, 返回值 al
# 递归时把 targetSum 减去当前结点值，叶子处判断剩余值

    .text
    .globl  hasPathSum
    .type   hasPathSum, @function
hasPathSum:
    testq   %rdi, %rdi
    jz      .Lps_no
    movq    8(%rdi), %rax
    movq    16(%rdi), %rcx
    testq   %rax, %rax
    jnz     .Lps_recurse
    testq   %rcx, %rcx
    jnz     .Lps_recurse
    movl    (%rdi), %eax            # 叶子结点
    cmpl    %esi, %eax
    sete    %al
    movzbl  %al, %eax
    ret
.Lps_recurse:
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    (%rbx), %eax
    subl    %eax, %r12d             # 剩余目标
    movq    8(%rbx), %rdi
    testq   %rdi, %rdi
    jz      .Lps_right
    movl    %r12d, %esi
    call    hasPathSum
    testl   %eax, %eax
    jnz     .Lps_yes
.Lps_right:
    movq    16(%rbx), %rdi
    testq   %rdi, %rdi
    jz      .Lps_no2
    movl    %r12d, %esi
    call    hasPathSum
    testl   %eax, %eax
    jnz     .Lps_yes
.Lps_no2:
    xorl    %eax, %eax
    jmp     .Lps_out
.Lps_yes:
    movl    $1, %eax
.Lps_out:
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
.Lps_no:
    xorl    %eax, %eax
    ret
    .size   hasPathSum, .-hasPathSum

    .section .note.GNU-stack,"",@progbits