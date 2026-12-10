# LeetCode 572. Subtree of Another Tree
# bool isSubtree(struct TreeNode *root, struct TreeNode *subRoot)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, rsi = subRoot, 返回值 al
# 对每个结点做一次结构等价判断，命中即返回，否则递归左右子树

    .text
    .globl  isSubtree
    .type   isSubtree, @function
isSubtree:
    testq   %rdi, %rdi
    jz      .Lst2_no
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    movq    %rdi, %rbx
    movq    %rsi, %r12
    movq    %rbx, %rdi
    call    .Ltree_same
    testl   %eax, %eax
    jnz     .Lst2_yes
    movq    8(%rbx), %rdi
    movq    %r12, %rsi
    call    isSubtree
    testl   %eax, %eax
    jnz     .Lst2_yes
    movq    16(%rbx), %rdi
    movq    %r12, %rsi
    call    isSubtree
    jmp     .Lst2_out
.Lst2_yes:
    movl    $1, %eax
.Lst2_out:
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
.Lst2_no:
    xorl    %eax, %eax
    ret
    .size   isSubtree, .-isSubtree

# 两棵树结构与值完全相同
.Ltree_same:
    cmpq    %rsi, %rdi
    je      .Lts_same
    testq   %rdi, %rdi
    jz      .Lts_diff
    testq   %rsi, %rsi
    jz      .Lts_diff
    movl    (%rdi), %eax
    cmpl    (%rsi), %eax
    jne     .Lts_diff
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    movq    %rdi, %rbx
    movq    %rsi, %r12
    movq    8(%rbx), %rdi
    movq    8(%r12), %rsi
    call    .Ltree_same
    testl   %eax, %eax
    jz      .Lts_done
    movq    16(%rbx), %rdi
    movq    16(%r12), %rsi
    call    .Ltree_same
.Lts_done:
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
.Lts_same:
    movl    $1, %eax
    ret
.Lts_diff:
    xorl    %eax, %eax
    ret

    .section .note.GNU-stack,"",@progbits