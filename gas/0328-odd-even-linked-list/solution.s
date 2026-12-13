# LeetCode 328. Odd Even Linked List
# struct ListNode *oddEvenList(struct ListNode *head)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 奇偶指针分别串链，最后把偶链接到奇链尾部。

    .text
    .globl  oddEvenList
    .type   oddEvenList, @function
oddEvenList:
    testq   %rdi, %rdi
    jz      .Loe_ret
    movq    8(%rdi), %rax
    testq   %rax, %rax
    jnz     .Loe_two
    movq    %rdi, %rax
    ret
.Loe_two:
    movq    %rdi, %r8
    movq    %rax, %r9
.Loe_loop:
    movq    8(%r9), %rcx
    movq    %rcx, 8(%r8)
    testq   %rcx, %rcx
    jz      .Loe_link
    movq    %rcx, %r8
    movq    8(%r8), %rdx
    movq    %rdx, 8(%r9)
    testq   %rdx, %rdx
    jz      .Loe_link
    movq    %rdx, %r9
    jmp     .Loe_loop
.Loe_link:
    movq    %rax, 8(%r8)
    movq    %rdi, %rax
.Loe_ret:
    ret
    .size   oddEvenList, .-oddEvenList

    .section .note.GNU-stack,"",@progbits