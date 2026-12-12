# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1123. Lowest Common Ancestor of Deepest Leaves
    # struct TreeNode* lcaDeepestLeaves(struct TreeNode* root)
    #
    # dfs 返回 (最深叶子深度, 该子树里的答案节点)：
    # 左右深度相等时答案就是当前节点，否则取更深那一侧的答案。
    .text
    .globl lcaDeepestLeaves
lcaDeepestLeaves:
    pushq %rbx
    pushq %r12
    call lc_dfs
    movq %rdx, %rax
    popq %r12
    popq %rbx
    ret
    # eax = 深度, rdx = 节点
lc_dfs:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    testq %rbx, %rbx
    jnz .Llc_dfsnz
    xorl %eax, %eax
    xorl %edx, %edx
    jmp .Llc_dfsend
.Llc_dfsnz:
    movq 8(%rbx), %rdi
    call lc_dfs
    movl %eax, %r12d
    movq %rdx, %r13
    movq 16(%rbx), %rdi
    call lc_dfs
    movl %eax, %r14d
    movq %rdx, %r15
    cmpl %r14d, %r12d
    je .Llc_dfssame
    jl .Llc_dfsright
    leal 1(%r12d), %eax
    movq %r13, %rdx
    jmp .Llc_dfsend
.Llc_dfsright:
    leal 1(%r14d), %eax
    movq %r15, %rdx
    jmp .Llc_dfsend
.Llc_dfssame:
    leal 1(%r12d), %eax
    movq %rbx, %rdx
.Llc_dfsend:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

