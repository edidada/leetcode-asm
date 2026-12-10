# LeetCode 141. Linked List Cycle
# bool hasCycle(struct ListNode *head)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = head, 返回值 al
# 快慢指针：快指针每次两步，与慢指针相遇即有环

    .text
    .globl  hasCycle
    .type   hasCycle, @function
hasCycle:
    movq    %rdi, %rax              # slow
    movq    %rdi, %rcx              # fast
.Lhc_loop:
    testq   %rcx, %rcx
    jz      .Lhc_no
    movq    8(%rcx), %rdx
    testq   %rdx, %rdx
    jz      .Lhc_no
    movq    8(%rax), %rax           # slow = slow->next
    movq    8(%rdx), %rcx           # fast = fast->next->next
    cmpq    %rcx, %rax
    jne     .Lhc_loop
    movl    $1, %eax
    ret
.Lhc_no:
    xorl    %eax, %eax
    ret
    .size   hasCycle, .-hasCycle

    .section .note.GNU-stack,"",@progbits