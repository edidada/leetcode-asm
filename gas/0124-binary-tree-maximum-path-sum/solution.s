# LeetCode 124. Binary Tree Maximum Path Sum
# int maxPathSum(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align  8
mp124_best:
    .zero   8

    .text

# g124(node) -> eax = 以 node 为起点向下的最大链增益（负值截断为 0）
g124:
    testq   %rdi, %rdi
    je      .Lg124_z
    pushq   %rbx
    pushq   %rbp
    pushq   %r12

    movq    %rdi, %rbx
    movq    8(%rbx), %rdi
    call    g124
    movl    %eax, %r12d
    movq    16(%rbx), %rdi
    call    g124
    movl    %eax, %ebp

    xorl    %eax, %eax
    testl   %r12d, %r12d
    jle     .Lg124_l0
    movl    %r12d, %eax
.Lg124_l0:
    xorl    %ecx, %ecx
    testl   %ebp, %ebp
    jle     .Lg124_r0
    movl    %ebp, %ecx
.Lg124_r0:
    movl    (%rbx), %edx
    addl    %eax, %edx
    addl    %ecx, %edx
    movslq  %edx, %rdx
    cmpq    mp124_best(%rip), %rdx
    jle     .Lg124_nb
    movq    %rdx, mp124_best(%rip)
.Lg124_nb:
    cmpl    %ecx, %eax
    jge     .Lg124_m1
    movl    %ecx, %eax
.Lg124_m1:
    addl    (%rbx), %eax
    testl   %eax, %eax
    jns     .Lg124_pos
    xorl    %eax, %eax
.Lg124_pos:
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Lg124_z:
    xorl    %eax, %eax
    ret

    .globl  maxPathSum
    .type   maxPathSum, @function
maxPathSum:
    pushq   %rbx
    subq    $16, %rsp
    movq    $-2147483648, %rax
    movq    %rax, mp124_best(%rip)
    call    g124
    movl    mp124_best(%rip), %eax
    addq    $16, %rsp
    popq    %rbx
    ret
    .size   maxPathSum, .-maxPathSum

    .section .note.GNU-stack,"",@progbits