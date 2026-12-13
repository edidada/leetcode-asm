# LeetCode 951. Flip Equivalent Binary Trees
# bool flipEquiv(struct TreeNode *root1, struct TreeNode *root2)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  flipEquiv
    .type   flipEquiv, @function
flipEquiv:
    testq   %rdi, %rdi
    jnz     .Lfe_n1
    testq   %rsi, %rsi
    jz      .Lfe_true
    jmp     .Lfe_false
.Lfe_n1:
    testq   %rsi, %rsi
    jz      .Lfe_false
    movl    (%rdi), %eax
    cmpl    (%rsi), %eax
    jne     .Lfe_false
    pushq   %rdi
    pushq   %rsi
    movq    8(%rdi), %rdi
    movq    8(%rsi), %rsi
    call    flipEquiv
    popq    %rsi
    popq    %rdi
    testl   %eax, %eax
    jz      .Lfe_cross
    pushq   %rdi
    pushq   %rsi
    movq    16(%rdi), %rdi
    movq    16(%rsi), %rsi
    call    flipEquiv
    popq    %rsi
    popq    %rdi
    testl   %eax, %eax
    jz      .Lfe_cross
    jmp     .Lfe_true
.Lfe_cross:
    pushq   %rdi
    pushq   %rsi
    movq    8(%rdi), %rdi
    movq    16(%rsi), %rsi
    call    flipEquiv
    popq    %rsi
    popq    %rdi
    testl   %eax, %eax
    jz      .Lfe_false
    pushq   %rdi
    pushq   %rsi
    movq    16(%rdi), %rdi
    movq    8(%rsi), %rsi
    call    flipEquiv
    popq    %rsi
    popq    %rdi
    testl   %eax, %eax
    jz      .Lfe_false
.Lfe_true:
    movl    $1, %eax
    ret
.Lfe_false:
    xorl    %eax, %eax
    ret
    .size   flipEquiv, .-flipEquiv

    .section .note.GNU-stack,"",@progbits
