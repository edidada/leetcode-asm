# LeetCode 337. House Robber III
# int rob3(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, 返回值 eax
# 树形 DP：子树返回 (g, f) = (eax, edx)，根结点取 f
#   g(n) = f(l) + f(r)（n 不抢）
#   f(n) = max(n->val + g(l) + g(r), g(n))

    .text
    .globl  rob3
    .type   rob3, @function
rob3:
    pushq   %rbx
    call    .Lrob_tree
    movl    %edx, %eax              # 根结点取 f
    popq    %rbx
    ret
    .size   rob3, .-rob3

.Lrob_tree:
    testq   %rdi, %rdi
    jz      .Lrt_null
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    movq    %rdi, %rbx
    movq    8(%rbx), %rdi
    call    .Lrob_tree
    movl    %edx, %ebp              # fL
    movl    %eax, %r12d             # gL
    movq    16(%rbx), %rdi
    call    .Lrob_tree
    movl    (%rbx), %ecx
    addl    %r12d, %ecx
    addl    %eax, %ecx              # rob = val + gL + gR
    movl    %ebp, %r8d
    addl    %edx, %r8d              # g = fL + fR
    movl    %r8d, %edx
    cmpl    %edx, %ecx
    jle     .Lrt_out
    movl    %ecx, %edx              # f = max(rob, g)
.Lrt_out:
    movl    %r8d, %eax
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Lrt_null:
    xorl    %eax, %eax
    xorl    %edx, %edx
    ret

    .section .note.GNU-stack,"",@progbits