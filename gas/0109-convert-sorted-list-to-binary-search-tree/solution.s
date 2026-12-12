# LeetCode 109. Convert Sorted List to Binary Search Tree
# struct TreeNode *sortedListToBST(struct ListNode *head)
# GAS (AT&T syntax) / System V AMD64 ABI
# ListNode: val 0, next 8 / TreeNode: val 0, left 8, right 16

    .text
    .globl  sortedListToBST
    .type   sortedListToBST, @function
sortedListToBST:
    testq   %rdi, %rdi
    jz      .Lb9_null
    movq    %rdi, %rcx
    xorl    %esi, %esi
.Lb9_cnt:
    testq   %rcx, %rcx
    jz      .Lb9_go
    incl    %esi
    movq    8(%rcx), %rcx
    jmp     .Lb9_cnt
.Lb9_go:
    jmp     .Lb9_rec
.Lb9_null:
    xorl    %eax, %eax
    ret
    .size   sortedListToBST, .-sortedListToBST

# Lb9_rec(head, len)
.Lb9_rec:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movq    %rdi, %r12
    movl    %esi, %r13d
    testl   %r13d, %r13d
    jle     .Lb9_retnull
    movl    %r13d, %r14d
    shrl    $1, %r14d

    movq    %r12, %rdi
    movl    %r14d, %esi
    call    .Lb9_rec
    movq    %rax, (%rsp)

    movq    %r12, %r15
    xorl    %ebx, %ebx
.Lb9_mv:
    cmpl    %r14d, %ebx
    jge     .Lb9_mvd
    movq    8(%r15), %r15
    incl    %ebx
    jmp     .Lb9_mv
.Lb9_mvd:
    movl    $24, %edi
    call    malloc@PLT
    movl    (%r15), %edx
    movl    %edx, (%rax)
    movq    (%rsp), %rdx
    movq    %rdx, 8(%rax)
    movq    %rax, %rbx

    movq    8(%r15), %rdi
    movl    %r13d, %esi
    subl    %r14d, %esi
    decl    %esi
    call    .Lb9_rec
    movq    %rax, 16(%rbx)
    movq    %rbx, %rax
    jmp     .Lb9_done
.Lb9_retnull:
    xorl    %eax, %eax
.Lb9_done:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .section .note.GNU-stack,"",@progbits
