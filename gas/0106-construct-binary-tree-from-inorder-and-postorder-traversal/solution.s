# LeetCode 106. Construct Binary Tree from Inorder and Postorder Traversal
# struct TreeNode *buildTreeInPost(int *inorder, int inorderSize, int *postorder, int postorderSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  buildTreeInPost
    .type   buildTreeInPost, @function
buildTreeInPost:
    xorl    %r8d, %r8d
    movl    %ecx, %r9d
    decl    %r9d
    movl    %esi, %ecx
    decl    %ecx
    movq    %rdx, %rsi
    xorl    %edx, %edx
    jmp     .Lb6_rec
    .size   buildTreeInPost, .-buildTreeInPost

# Lb6_rec(in, post, is, ie, ps, pe)
.Lb6_rec:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $24, %rsp
    movq    %rdi, %r12
    movq    %rsi, %r13
    movl    %edx, %r14d
    movl    %ecx, %r15d
    movl    %r8d, %ebx
    movl    %r9d, %ebp
    cmpl    %r15d, %r14d
    jg      .Lb6_null

    movslq  %ebp, %rcx
    movl    -4(%r13,%rcx,4), %eax
    movl    %r14d, %r8d
.Lb6_find:
    cmpl    %r15d, %r8d
    jg      .Lb6_null
    movslq  %r8d, %rcx
    cmpl    %eax, (%r12,%rcx,4)
    je      .Lb6_found
    incl    %r8d
    jmp     .Lb6_find
.Lb6_found:
    movl    %r8d, %r10d
    movl    %r10d, 16(%rsp)

    movq    %r12, %rdi
    movq    %r13, %rsi
    movl    %r14d, %edx
    movl    %r10d, %ecx
    decl    %ecx
    movl    %ebx, %r8d
    movl    %ebx, %r9d
    addl    %r10d, %r9d
    subl    %r14d, %r9d
    decl    %r9d
    call    .Lb6_rec
    movq    %rax, (%rsp)

    movl    16(%rsp), %r10d
    movq    %r12, %rdi
    movq    %r13, %rsi
    movl    %r10d, %edx
    incl    %edx
    movl    %r15d, %ecx
    movl    %ebx, %r8d
    addl    %r10d, %r8d
    subl    %r14d, %r8d
    movl    %ebp, %r9d
    decl    %r9d
    call    .Lb6_rec
    movq    %rax, 8(%rsp)

    movl    $24, %edi
    call    malloc@PLT
    movl    16(%rsp), %r10d
    movslq  %r10d, %rcx
    movl    (%r12,%rcx,4), %edx
    movl    %edx, (%rax)
    movq    (%rsp), %rdx
    movq    %rdx, 8(%rax)
    movq    8(%rsp), %rdx
    movq    %rdx, 16(%rax)
    jmp     .Lb6_done
.Lb6_null:
    xorl    %eax, %eax
.Lb6_done:
    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .section .note.GNU-stack,"",@progbits
