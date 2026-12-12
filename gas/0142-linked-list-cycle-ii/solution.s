# LeetCode 142. Linked List Cycle II
# struct ListNode *detectCycle(struct ListNode *head)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# Floyd 判圈：快慢指针相遇后，一个指针回到 head，两指针同速再走，相遇点即入环点。

    .text
    .globl  detectCycle
    .type   detectCycle, @function
detectCycle:
    movq    %rdi, %r8
    movq    %rdi, %r9
.Ldc_loop:
    testq   %r9, %r9
    je      .Ldc_nul
    movq    8(%r9), %r9
    testq   %r9, %r9
    je      .Ldc_nul
    movq    8(%r9), %r9
    movq    8(%r8), %r8
    cmpq    %r8, %r9
    jne     .Ldc_loop
    movq    %rdi, %rax
.Ldc_entry:
    cmpq    %r8, %rax
    je      .Ldc_found
    movq    8(%rax), %rax
    movq    8(%r8), %r8
    jmp     .Ldc_entry
.Ldc_found:
    ret
.Ldc_nul:
    xorl    %eax, %eax
    ret
    .size   detectCycle, .-detectCycle

    .section .note.GNU-stack,"",@progbits