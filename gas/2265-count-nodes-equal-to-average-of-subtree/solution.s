# LeetCode 2265. Count Nodes Equal to Average of Subtree
# int averageOfSubtree(struct TreeNode *root)
# 后序遍历：每个子树返回 (节点值之和, 节点个数)。
# 若 floor(sum / count) == 当前节点值，则计数加一。
# 用乘法判断，避免除法：val * count <= sum < (val + 1) * count。
#
# TreeNode 布局: val 在 0, left 在 8, right 在 16。
# System V AMD64 ABI: rdi = root, 返回值 eax

    .text
    .globl  averageOfSubtree
    .type   averageOfSubtree, @function
averageOfSubtree:
    movl    $0, avg_count(%rip)
    subq    $8, %rsp
    call    .Lavg_walk
    addq    $8, %rsp
    movl    avg_count(%rip), %eax
    ret
    .size   averageOfSubtree, .-averageOfSubtree

# avg_walk(struct TreeNode *node)
# 返回 rax = 子树和, rdx = 子树节点数
.Lavg_walk:
    pushq   %rbp
    movq    %rsp, %rbp
    subq    $32, %rsp
    movq    %rdi, -8(%rbp)
    testq   %rdi, %rdi
    jz      .Law_null

    movl    (%rdi), %eax
    movl    %eax, -16(%rbp)         # 当前节点值

    movq    8(%rdi), %rdi
    call    .Lavg_walk
    movq    %rax, -24(%rbp)         # 左子树和
    movl    %edx, -28(%rbp)         # 左子树节点数

    movq    -8(%rbp), %rdi
    movq    16(%rdi), %rdi
    call    .Lavg_walk

    addq    -24(%rbp), %rax         # sum = val + left + right
    movslq  -16(%rbp), %rcx
    addq    %rcx, %rax

    movslq  %edx, %rdx              # 右子树节点数
    movslq  -28(%rbp), %rcx
    addq    %rcx, %rdx
    incq    %rdx                    # count

    movslq  -16(%rbp), %rcx
    imulq   %rdx, %rcx              # val * count
    cmpq    %rax, %rcx
    jg      .Law_skip
    movq    %rax, %r8
    subq    %rcx, %r8               # sum - val * count
    cmpq    %rdx, %r8
    jae     .Law_skip
    incl    avg_count(%rip)

.Law_skip:
    leave
    ret

.Law_null:
    xorl    %eax, %eax
    xorl    %edx, %edx
    leave
    ret

    .bss
    .align  4
avg_count:
    .zero   4

    .section .note.GNU-stack,"",@progbits