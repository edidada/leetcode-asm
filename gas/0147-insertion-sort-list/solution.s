# LeetCode 147. Insertion Sort List
# struct ListNode *insertionSortList(struct ListNode *head)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 哑结点 + 对每个节点在已排序段里线性找插入位置。

    .text
    .globl  insertionSortList
    .type   insertionSortList, @function
insertionSortList:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r13
    movl    $16, %edi
    call    malloc@PLT
    movq    %rax, %r12
    movq    $0, (%r12)
    movq    $0, 8(%r12)

.Lis_loop:
    testq   %r13, %r13
    jz      .Lis_done
    movq    8(%r13), %r14
    movq    %r12, %rbx
.Lis_find:
    movq    8(%rbx), %rax
    testq   %rax, %rax
    jz      .Lis_ins
    movl    (%rax), %ecx
    cmpl    (%r13), %ecx
    jge     .Lis_ins
    movq    %rax, %rbx
    jmp     .Lis_find
.Lis_ins:
    movq    8(%rbx), %rax
    movq    %rax, 8(%r13)
    movq    %r13, 8(%rbx)
    movq    %r14, %r13
    jmp     .Lis_loop
.Lis_done:
    movq    8(%r12), %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   insertionSortList, .-insertionSortList

    .section .note.GNU-stack,"",@progbits