# LeetCode 105. Construct Binary Tree from Preorder and Inorder Traversal
# struct TreeNode *buildTree(int *preorder, int preorderSize, int *inorder, int inorderSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  buildTree
    .type   buildTree, @function
buildTree:
    xorl    %r8d, %r8d
    movl    %esi, %r10d
    movq    %rdx, %rsi
    xorl    %edx, %edx
    movl    %r10d, %ecx
    jmp     .Lb5_rec
    .size   buildTree, .-buildTree

# Lb5_rec(pre, in, ps, pe, is)
.Lb5_rec:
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
    cmpl    %r15d, %r14d
    jge     .Lb5_null

    movslq  %r14d, %rcx
    movl    (%r12,%rcx,4), %eax
    movl    %ebx, %ebp
    movl    %r15d, %r9d
    subl    %r14d, %r9d
    addl    %ebx, %r9d
.Lb5_find:
    cmpl    %r9d, %ebp
    jge     .Lb5_null
    movslq  %ebp, %rcx
    cmpl    %eax, (%r13,%rcx,4)
    je      .Lb5_found
    incl    %ebp
    jmp     .Lb5_find
.Lb5_found:
    movq    %r12, %rdi
    movq    %r13, %rsi
    movl    %r14d, %edx
    incl    %edx
    movl    %r14d, %ecx
    incl    %ecx
    addl    %ebp, %ecx
    subl    %ebx, %ecx
    movl    %ebx, %r8d
    call    .Lb5_rec
    movq    %rax, (%rsp)

    movq    %r12, %rdi
    movq    %r13, %rsi
    movl    %r14d, %edx
    incl    %edx
    addl    %ebp, %edx
    subl    %ebx, %edx
    movl    %r15d, %ecx
    leal    1(%rbp), %r8d
    call    .Lb5_rec
    movq    %rax, 8(%rsp)

    movl    $24, %edi
    call    malloc@PLT
    movslq  %r14d, %rcx
    movl    (%r12,%rcx,4), %edx
    movl    %edx, (%rax)
    movq    (%rsp), %rdx
    movq    %rdx, 8(%rax)
    movq    8(%rsp), %rdx
    movq    %rdx, 16(%rax)
    jmp     .Lb5_done
.Lb5_null:
    xorl    %eax, %eax
.Lb5_done:
    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .section .note.GNU-stack,"",@progbits
