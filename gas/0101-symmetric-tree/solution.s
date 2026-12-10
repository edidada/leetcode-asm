# LeetCode 101. Symmetric Tree
# bool isSymmetric(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, 返回值 al
# 镜像比较：左的左对右的右，左的右对右的左

    .text
    .globl  isSymmetric
    .type   isSymmetric, @function
isSymmetric:
    testq   %rdi, %rdi
    jz      .Lsy_trivial
    movq    %rdi, %rax
    movq    8(%rax), %rdi           # 左子树
    movq    16(%rax), %rsi          # 右子树
    jmp     .Lsy_mirror
.Lsy_trivial:
    movl    $1, %eax
    ret
    .size   isSymmetric, .-isSymmetric

.Lsy_mirror:
    cmpq    %rsi, %rdi
    je      .Lsy_same
    testq   %rdi, %rdi
    jz      .Lsy_diff
    testq   %rsi, %rsi
    jz      .Lsy_diff
    movl    (%rdi), %eax
    cmpl    (%rsi), %eax
    jne     .Lsy_diff
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    movq    %rdi, %rbx
    movq    %rsi, %r12
    movq    8(%rbx), %rdi           # 左的左
    movq    16(%r12), %rsi          # 右的右
    call    .Lsy_mirror
    testl   %eax, %eax
    jz      .Lsy_done
    movq    16(%rbx), %rdi          # 左的右
    movq    8(%r12), %rsi           # 右的左
    call    .Lsy_mirror
.Lsy_done:
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
.Lsy_same:
    movl    $1, %eax
    ret
.Lsy_diff:
    xorl    %eax, %eax
    ret

    .section .note.GNU-stack,"",@progbits