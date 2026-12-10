# LeetCode 206. Reverse Linked List
# struct ListNode *reverseList(struct ListNode *head)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = head, 返回值 rax
# 三指针迭代反转（val 偏移 0，next 偏移 8）

    .text
    .globl  reverseList
    .type   reverseList, @function
reverseList:
    xorl    %eax, %eax              # prev = NULL
.Lrl_loop:
    testq   %rdi, %rdi
    jz      .Lrl_done
    movq    8(%rdi), %rdx           # next = cur->next
    movq    %rax, 8(%rdi)           # cur->next = prev
    movq    %rdi, %rax              # prev = cur
    movq    %rdx, %rdi              # cur = next
    jmp     .Lrl_loop
.Lrl_done:
    ret
    .size   reverseList, .-reverseList

    .section .note.GNU-stack,"",@progbits