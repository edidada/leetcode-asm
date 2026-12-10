# LeetCode 83. Remove Duplicates from Sorted List
# struct ListNode *deleteDuplicates(struct ListNode *head)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = head, 返回值 rax
# 单指针摘除重复的后继结点

    .text
    .globl  deleteDuplicates
    .type   deleteDuplicates, @function
deleteDuplicates:
    testq   %rdi, %rdi
    jz      .Ldd_null
    movq    %rdi, %r8
.Ldd_loop:
    movq    8(%r8), %r9
    testq   %r9, %r9
    jz      .Ldd_done
    movl    (%r9), %eax
    cmpl    (%r8), %eax
    jne     .Ldd_advance
    movq    8(%r9), %r10
    movq    %r10, 8(%r8)            # 跳过重复结点
    jmp     .Ldd_loop
.Ldd_advance:
    movq    %r9, %r8
    jmp     .Ldd_loop
.Ldd_done:
    movq    %rdi, %rax
    ret
.Ldd_null:
    xorl    %eax, %eax
    ret
    .size   deleteDuplicates, .-deleteDuplicates

    .section .note.GNU-stack,"",@progbits