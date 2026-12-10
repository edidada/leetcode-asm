# LeetCode 237. Delete Node in a Linked List
# void deleteNode(struct ListNode *node)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = node
# 把后继结点的值搬进当前结点，再跳过后继（val 0、next 8）

    .text
    .globl  deleteNode
    .type   deleteNode, @function
deleteNode:
    movq    8(%rdi), %rax           # next
    movl    (%rax), %edx
    movl    %edx, (%rdi)            # node->val = next->val
    movq    8(%rax), %rdx
    movq    %rdx, 8(%rdi)           # node->next = next->next
    ret
    .size   deleteNode, .-deleteNode

    .section .note.GNU-stack,"",@progbits