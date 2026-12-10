# LeetCode 876. Middle of the Linked List
# struct ListNode *middleNode(struct ListNode *head)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = head, 返回值 rax
# 快慢指针：快指针走两步、慢指针走一步（val 0、next 8）

    .text
    .globl  middleNode
    .type   middleNode, @function
middleNode:
    movq    %rdi, %rax              # slow
    movq    %rdi, %rdx              # fast
.Lmn_loop:
    testq   %rdx, %rdx
    jz      .Lmn_done
    movq    8(%rdx), %rcx           # fast->next
    testq   %rcx, %rcx
    jz      .Lmn_done
    movq    8(%rax), %rax           # slow = slow->next
    movq    8(%rcx), %rdx           # fast = fast->next->next
    jmp     .Lmn_loop
.Lmn_done:
    ret
    .size   middleNode, .-middleNode

    .section .note.GNU-stack,"",@progbits