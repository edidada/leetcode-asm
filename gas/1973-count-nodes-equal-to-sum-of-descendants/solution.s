# LeetCode 1973. Count Nodes Equal to Sum of Descendants
# int equalToDescendants(struct TreeNode *root)
# 后序遍历：递归返回子树所有节点值之和，若当前节点的值等于左右子树
# 返回值之和，则计数加一。TreeNode 布局：val @0, left @8, right @16。
#
# System V AMD64 ABI: rdi = root, 返回值 eax

    .text
    .globl  equalToDescendants
    .type   equalToDescendants, @function
equalToDescendants:
    movl    $0, eq_count(%rip)
    subq    $8, %rsp
    call    .Ldesc_sum
    addq    $8, %rsp
    movl    eq_count(%rip), %eax
    ret
    .size   equalToDescendants, .-equalToDescendants

# long long desc_sum(struct TreeNode *node)
# 返回以 node 为根的子树节点值之和（空树为 0）
.Ldesc_sum:
    testq   %rdi, %rdi
    jz      .Lds_zero

    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx

    movq    8(%rbx), %rdi
    call    .Ldesc_sum
    movq    %rax, %r12              # 左子树和

    movq    16(%rbx), %rdi
    call    .Ldesc_sum
    movq    %rax, %r13              # 右子树和

    addq    %r12, %r13              # 后代节点值之和
    movslq  (%rbx), %rax
    cmpq    %r13, %rax
    jne     .Lds_no_count
    incl    eq_count(%rip)
.Lds_no_count:
    addq    %r13, %rax              # 子树和 = 当前值 + 后代和

    popq    %r13
    popq    %r12
    popq    %rbx
    ret

.Lds_zero:
    xorl    %eax, %eax
    ret

    .bss
    .align  4
eq_count:
    .zero   4

    .section .note.GNU-stack,"",@progbits