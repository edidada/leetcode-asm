# LeetCode 979. Distribute Coins in Binary Tree
# int distributeCoins(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 4
ans979:
    .zero 4

    .text
    .globl  distributeCoins
    .type   distributeCoins, @function
distributeCoins:
    movl    $0, ans979(%rip)
    call    .Ldc_d
    movl    ans979(%rip), %eax
    ret
.Ldc_d:
    testq   %rdi, %rdi
    jz      .Ldc_zero
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    movq    %rdi, %rbp
    movq    8(%rbp), %rdi
    call    .Ldc_d
    movl    %eax, %ebx
    movq    16(%rbp), %rdi
    call    .Ldc_d
    movl    %eax, %r12d
    movl    %ebx, %r8d
    testl   %r8d, %r8d
    jns     .Ldc_a1
    negl    %r8d
.Ldc_a1:
    movl    %r12d, %r9d
    testl   %r9d, %r9d
    jns     .Ldc_a2
    negl    %r9d
.Ldc_a2:
    addl    %r9d, %r8d
    addl    %r8d, ans979(%rip)
    movl    %ebx, %eax
    addl    %r12d, %eax
    addl    (%rbp), %eax
    decl    %eax
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Ldc_zero:
    xorl    %eax, %eax
    ret
    .size   distributeCoins, .-distributeCoins

    .section .note.GNU-stack,"",@progbits
