# LeetCode 257. Binary Tree Paths
# char **binaryTreePaths(struct TreeNode *root, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# DFS 维护当前路径数组 stk257（按深度存节点值），叶子节点处格式化 "a->b->c"。

    .bss
    .align  8
out257:
    .zero   256*8
buf257:
    .zero   16384
stk257:
    .zero   512*4
dep257:
    .zero   4
rs257:
    .zero   8

    .text
    .globl  binaryTreePaths
    .type   binaryTreePaths, @function
binaryTreePaths:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rsi, rs257(%rip)
    movl    $0, dep257(%rip)
    leaq    buf257(%rip), %r15
    xorl    %r14d, %r14d
    call    .Lbp_dfs
    movq    rs257(%rip), %rsi
    movl    %r14d, (%rsi)
    leaq    out257(%rip), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Lbp_dfs:
    testq   %rdi, %rdi
    je      .Lbp_r
    pushq   %rbx
    movq    %rdi, %rbx
    movl    dep257(%rip), %eax
    movl    (%rbx), %edx
    leaq    stk257(%rip), %r8
    movl    %edx, (%r8,%rax,4)
    incl    %eax
    movl    %eax, dep257(%rip)
    movq    8(%rbx), %rcx
    movq    16(%rbx), %rdx
    orq     %rdx, %rcx
    jnz     .Lbp_nl
    call    .Lbp_emit
    jmp     .Lbp_pop
.Lbp_nl:
    movq    8(%rbx), %rdi
    call    .Lbp_dfs
    movq    16(%rbx), %rdi
    call    .Lbp_dfs
.Lbp_pop:
    decl    dep257(%rip)
    popq    %rbx
.Lbp_r:
    ret
.Lbp_emit:
    leaq    out257(%rip), %rax
    movq    %r15, (%rax,%r14,8)
    xorl    %ecx, %ecx
.Lbp_el:
    cmpl    dep257(%rip), %ecx
    jge     .Lbp_ed
    testl   %ecx, %ecx
    jz      .Lbp_e1
    movb    $45, (%r15)
    incq    %r15
    movb    $62, (%r15)
    incq    %r15
.Lbp_e1:
    leaq    stk257(%rip), %rax
    movl    (%rax,%rcx,4), %eax
    call    .Lbp_wnum
    incl    %ecx
    jmp     .Lbp_el
.Lbp_ed:
    movb    $0, (%r15)
    incq    %r15
    incl    %r14d
    ret
.Lbp_wnum:
    movslq  %eax, %rax
    testq   %rax, %rax
    jns     .Lbp_d0
    movb    $45, (%r15)
    incq    %r15
    negq    %rax
.Lbp_d0:
    movl    $10, %r9d
    xorl    %r8d, %r8d
.Lbp_d1:
    xorl    %edx, %edx
    divq    %r9
    addb    $48, %dl
    pushq   %rdx
    incl    %r8d
    testq   %rax, %rax
    jnz     .Lbp_d1
.Lbp_d2:
    popq    %rdx
    movb    %dl, (%r15)
    incq    %r15
    decl    %r8d
    jnz     .Lbp_d2
    ret
    .size   binaryTreePaths, .-binaryTreePaths

    .section .note.GNU-stack,"",@progbits
