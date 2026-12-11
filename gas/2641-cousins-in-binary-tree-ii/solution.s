# LeetCode 2641. Cousins in Binary Tree II
# struct TreeNode *replaceValueInTree(struct TreeNode *root)
# 按层 BFS。同一层中，只有兄弟结点不能算作堂兄弟，
# 因此孩子的新值 = 下一层总和 - 该结点两个孩子的和。
#
# TreeNode: val 在偏移 0，left 在偏移 8，right 在偏移 16
# System V AMD64 ABI: rdi = root，返回值 rax

    .text
    .globl  replaceValueInTree
    .type   replaceValueInTree, @function
replaceValueInTree:
    testq   %rdi, %rdi
    jz      .Lct_null

    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # root
    movl    $0, (%r12)              # 根结点没有堂兄弟
    leaq    ct_queue(%rip), %rbx
    movq    %r12, (%rbx)
    xorl    %r13d, %r13d            # head
    movl    $1, %r14d               # tail
    subq    $8, %rsp

.Lct_level:
    cmpl    %r14d, %r13d
    jge     .Lct_done
    movl    %r13d, %r15d            # level_start
    movl    %r14d, %ebp             # level_end

    # 先求下一层总和
    xorl    %r8d, %r8d
    movl    %r15d, %r9d
.Lct_sum_next:
    cmpl    %ebp, %r9d
    jge     .Lct_assign_setup
    movq    (%rbx,%r9,8), %r10
    movq    8(%r10), %rax
    testq   %rax, %rax
    jz      .Lct_sum_right
    movslq  (%rax), %rdx
    addq    %rdx, %r8
.Lct_sum_right:
    movq    16(%r10), %rax
    testq   %rax, %rax
    jz      .Lct_sum_next_node
    movslq  (%rax), %rdx
    addq    %rdx, %r8
.Lct_sum_next_node:
    incl    %r9d
    jmp     .Lct_sum_next

.Lct_assign_setup:
    movl    %r15d, %r9d
.Lct_assign:
    cmpl    %ebp, %r9d
    jge     .Lct_level_done
    movq    (%rbx,%r9,8), %r10

    # 兄弟和（包含自己）
    xorl    %r11d, %r11d
    movq    8(%r10), %rax
    testq   %rax, %rax
    jz      .Lct_sib_right
    movslq  (%rax), %rdx
    addq    %rdx, %r11
.Lct_sib_right:
    movq    16(%r10), %rax
    testq   %rax, %rax
    jz      .Lct_set_children
    movslq  (%rax), %rdx
    addq    %rdx, %r11

.Lct_set_children:
    movq    8(%r10), %rax
    testq   %rax, %rax
    jz      .Lct_no_left
    movq    %r8, %rdx
    subq    %r11, %rdx
    movl    %edx, (%rax)
    movq    %rax, (%rbx,%r14,8)
    incl    %r14d
.Lct_no_left:
    movq    16(%r10), %rax
    testq   %rax, %rax
    jz      .Lct_next_node
    movq    %r8, %rdx
    subq    %r11, %rdx
    movl    %edx, (%rax)
    movq    %rax, (%rbx,%r14,8)
    incl    %r14d
.Lct_next_node:
    incl    %r9d
    jmp     .Lct_assign

.Lct_level_done:
    movl    %ebp, %r13d
    jmp     .Lct_level

.Lct_done:
    addq    $8, %rsp
    movq    %r12, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

.Lct_null:
    xorl    %eax, %eax
    ret
    .size   replaceValueInTree, .-replaceValueInTree

    .bss
    .align  8
ct_queue:
    .zero   800040

    .section .note.GNU-stack,"",@progbits