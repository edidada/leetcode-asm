# LeetCode 199. Binary Tree Right Side View
# int *rightSideView(struct TreeNode *root, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 层序 BFS（静态队列），每层最后一个节点即右视图元素。

    .bss
    .align  8
q199:
    .zero   256*8
out199:
    .zero   256*4

    .text
    .globl  rightSideView
    .type   rightSideView, @function
rightSideView:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rsi, %r14
    testq   %rdi, %rdi
    jz      .Lrv_empty
    leaq    q199(%rip), %r12
    movq    %rdi, (%r12)
    movl    $1, %ebx
    xorl    %ebp, %ebp
    xorl    %r13d, %r13d
.Lrv_lvl:
    cmpl    %ebx, %ebp
    jge     .Lrv_done
    movl    %ebx, %r8d
    subl    %ebp, %r8d
    xorl    %r9d, %r9d
.Lrv_node:
    movq    (%r12,%rbp,8), %rax
    incl    %ebp
    movq    8(%rax), %rdx
    testq   %rdx, %rdx
    jz      .Lrv_nl
    movq    %rdx, (%r12,%rbx,8)
    incl    %ebx
.Lrv_nl:
    movq    16(%rax), %rdx
    testq   %rdx, %rdx
    jz      .Lrv_nr
    movq    %rdx, (%r12,%rbx,8)
    incl    %ebx
.Lrv_nr:
    incl    %r9d
    cmpl    %r8d, %r9d
    jl      .Lrv_node
    movl    (%rax), %ecx
    leaq    out199(%rip), %rdx
    movl    %ecx, (%rdx,%r13,4)
    incl    %r13d
    jmp     .Lrv_lvl
.Lrv_done:
    movl    %r13d, (%r14)
    leaq    out199(%rip), %rax
    jmp     .Lrv_ret
.Lrv_empty:
    movl    $0, (%r14)
    leaq    out199(%rip), %rax
.Lrv_ret:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   rightSideView, .-rightSideView

    .section .note.GNU-stack,"",@progbits