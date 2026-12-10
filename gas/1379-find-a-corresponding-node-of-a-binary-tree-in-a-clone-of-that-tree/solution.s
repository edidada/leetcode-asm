# LeetCode 1379. Find a Corresponding Node of a Binary Tree in a Clone of That Tree
# struct TreeNode *getTargetCopy(struct TreeNode *original,
#                               struct TreeNode *cloned,
#                               struct TreeNode *target)
# 在克隆树中做迭代 DFS，找到与 target 值相同的节点并返回。
#
# TreeNode 布局：val 在偏移 0，left 在偏移 8，right 在偏移 16。
# System V AMD64 ABI: rdi = original, rsi = cloned, rdx = target

    .text
    .globl  getTargetCopy
    .type   getTargetCopy, @function
getTargetCopy:
    movl    (%rdx), %r8d            # target->val
    leaq    target_stack(%rip), %r9
    xorl    %r10d, %r10d            # 栈顶

    movq    %rsi, (%r9,%r10,8)
    incl    %r10d

.Ltc_loop:
    testl   %r10d, %r10d
    jz      .Ltc_not_found
    decl    %r10d
    movq    (%r9,%r10,8), %rax
    testq   %rax, %rax
    jz      .Ltc_loop

    cmpl    %r8d, (%rax)
    je      .Ltc_found

    movq    8(%rax), %rcx
    movq    %rcx, (%r9,%r10,8)
    incl    %r10d
    movq    16(%rax), %rcx
    movq    %rcx, (%r9,%r10,8)
    incl    %r10d
    jmp     .Ltc_loop

.Ltc_found:
    ret

.Ltc_not_found:
    xorl    %eax, %eax
    ret
    .size   getTargetCopy, .-getTargetCopy

    .bss
    .align  8
target_stack:
    .zero   160000

    .section .note.GNU-stack,"",@progbits