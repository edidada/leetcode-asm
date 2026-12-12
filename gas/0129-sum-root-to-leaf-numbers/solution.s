# LeetCode 129. Sum Root to Leaf Numbers
# int sumNumbers(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align  8
sn129_sum:
    .zero   8

    .text

# s129(node, val)
s129:
    testq   %rdi, %rdi
    je      .Ls129_z
    pushq   %rbx
    pushq   %rbp
    pushq   %r12

    movq    %rdi, %rbx
    movl    %esi, %eax
    imull   $10, %eax, %eax
    addl    (%rbx), %eax
    movl    %eax, %ebp

    movq    8(%rbx), %rcx
    movq    16(%rbx), %rdx
    movq    %rcx, %r8
    orq     %rdx, %r8
    jnz     .Ls129_rec

    movslq  %ebp, %rax
    addq    %rax, sn129_sum(%rip)
    jmp     .Ls129_done
.Ls129_rec:
    movq    %rcx, %rdi
    movl    %ebp, %esi
    call    s129
    movq    16(%rbx), %rdi
    movl    %ebp, %esi
    call    s129
.Ls129_done:
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Ls129_z:
    ret

    .globl  sumNumbers
    .type   sumNumbers, @function
sumNumbers:
    pushq   %rbx
    subq    $16, %rsp
    movq    $0, sn129_sum(%rip)
    xorl    %esi, %esi
    call    s129
    movl    sn129_sum(%rip), %eax
    addq    $16, %rsp
    popq    %rbx
    ret
    .size   sumNumbers, .-sumNumbers

    .section .note.GNU-stack,"",@progbits