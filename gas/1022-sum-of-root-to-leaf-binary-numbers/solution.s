# LeetCode 1022. Sum of Root To Leaf Binary Numbers
# int sumRootToLeaf(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, 返回值 eax
# 前序递归把路径值左移一位再加当前位，叶子处返回该路径值

    .text
    .globl  sumRootToLeaf
    .type   sumRootToLeaf, @function
sumRootToLeaf:
    xorl    %esi, %esi
    jmp     .Lleaf_sum
    .size   sumRootToLeaf, .-sumRootToLeaf

.Lleaf_sum:
    testq   %rdi, %rdi
    jz      .Lls_zero
    addl    %esi, %esi              # 路径值左移一位
    movl    (%rdi), %eax
    addl    %eax, %esi
    movq    8(%rdi), %rax
    movq    16(%rdi), %rcx
    testq   %rax, %rax
    jnz     .Lls_has_child
    testq   %rcx, %rcx
    jnz     .Lls_has_child
    movl    %esi, %eax              # 叶子
    ret
.Lls_has_child:
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    $0, (%rsp)
    movq    8(%rbx), %rdi
    testq   %rdi, %rdi
    jz      .Lls_right
    movl    %r12d, %esi
    call    .Lleaf_sum
    movl    %eax, (%rsp)
.Lls_right:
    movq    16(%rbx), %rdi
    testq   %rdi, %rdi
    jz      .Lls_sum_done
    movl    %r12d, %esi
    call    .Lleaf_sum
    addl    (%rsp), %eax
    jmp     .Lls_out
.Lls_sum_done:
    movl    (%rsp), %eax
.Lls_out:
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
.Lls_zero:
    xorl    %eax, %eax
    ret

    .section .note.GNU-stack,"",@progbits