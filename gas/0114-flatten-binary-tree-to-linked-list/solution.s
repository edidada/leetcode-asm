# LeetCode 114. Flatten Binary Tree to Linked List
# void flatten(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  flatten
    .type   flatten, @function
flatten:
    testq   %rdi, %rdi
    jz      .Lf14_out
    pushq   %rbx
    call    .Lf14
    popq    %rbx
.Lf14_out:
    ret
    .size   flatten, .-flatten

# struct TreeNode *Lf14(struct TreeNode *node)
.Lf14:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    xorl    %r12d, %r12d
    xorl    %r13d, %r13d

    movq    8(%rbx), %rdi
    testq   %rdi, %rdi
    jz      .Lf14_nl
    call    .Lf14
    movq    %rax, %r12
.Lf14_nl:
    movq    16(%rbx), %rdi
    testq   %rdi, %rdi
    jz      .Lf14_nr
    call    .Lf14
    movq    %rax, %r13
.Lf14_nr:
    testq   %r12, %r12
    jz      .Lf14_noleft
    movq    16(%rbx), %rax
    movq    %rax, 16(%r12)
    movq    8(%rbx), %rax
    movq    %rax, 16(%rbx)
    movq    $0, 8(%rbx)
    testq   %r13, %r13
    jz      .Lf14_useleft
    movq    %r13, %rax
    jmp     .Lf14_done
.Lf14_useleft:
    movq    %r12, %rax
    jmp     .Lf14_done
.Lf14_noleft:
    testq   %r13, %r13
    jz      .Lf14_self
    movq    %r13, %rax
    jmp     .Lf14_done
.Lf14_self:
    movq    %rbx, %rax
.Lf14_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .section .note.GNU-stack,"",@progbits
