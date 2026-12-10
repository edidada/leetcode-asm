# LeetCode 559. Maximum Depth of N-ary Tree
# int maxDepthNary(struct NaryNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, 返回值 eax
# 递归所有子结点取最大深度后加一（val 0、numChildren 4、children 8）

    .text
    .globl  maxDepthNary
    .type   maxDepthNary, @function
maxDepthNary:
    testq   %rdi, %rdi
    jz      .Lmdn_zero
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    xorl    %r12d, %r12d            # 最大子深度
    xorl    %r13d, %r13d            # 子结点下标
.Lmdn_loop:
    cmpl    4(%rbx), %r13d
    jge     .Lmdn_done
    movq    8(%rbx), %rax
    movq    (%rax,%r13,8), %rdi
    call    maxDepthNary
    cmpl    %r12d, %eax
    cmovg   %eax, %r12d
    incl    %r13d
    jmp     .Lmdn_loop
.Lmdn_done:
    leal    1(%r12), %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lmdn_zero:
    xorl    %eax, %eax
    ret
    .size   maxDepthNary, .-maxDepthNary

    .section .note.GNU-stack,"",@progbits