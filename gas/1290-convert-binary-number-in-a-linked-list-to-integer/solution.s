# LeetCode 1290. Convert Binary Number in a Linked List to Integer
# int getDecimalValue(struct ListNode *head)
# 从头到尾遍历链表，每读一位执行 result = result * 2 + val。
#
# struct ListNode { int val; struct ListNode *next; };
# System V AMD64 ABI: rdi = head, 返回值 eax

    .text
    .globl  getDecimalValue
    .type   getDecimalValue, @function
getDecimalValue:
    xorl    %eax, %eax
.Lgd_loop:
    testq   %rdi, %rdi
    jz      .Lgd_done
    shll    $1, %eax
    orl     (%rdi), %eax            # val 为 0 或 1
    movq    8(%rdi), %rdi           # next
    jmp     .Lgd_loop
.Lgd_done:
    ret
    .size   getDecimalValue, .-getDecimalValue

    .section .note.GNU-stack,"",@progbits