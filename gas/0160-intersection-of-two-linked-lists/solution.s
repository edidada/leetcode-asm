# LeetCode 160. Intersection of Two Linked Lists
# struct ListNode *getIntersectionNode(struct ListNode *headA, struct ListNode *headB)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = headA, rsi = headB, 返回值 rax
# 走完自己的链表就切换到对方起点，两指针走过相同总长后必然在交点相遇

    .text
    .globl  getIntersectionNode
    .type   getIntersectionNode, @function
getIntersectionNode:
    movq    %rdi, %r8               # 保存 headA
    movq    %rsi, %r9               # 保存 headB
.Lgi_loop:
    cmpq    %rsi, %rdi
    je      .Lgi_done
    testq   %rdi, %rdi
    jz      .Lgi_a_null
    movq    8(%rdi), %rdi
    jmp     .Lgi_b_step
.Lgi_a_null:
    movq    %r9, %rdi
.Lgi_b_step:
    testq   %rsi, %rsi
    jz      .Lgi_b_null
    movq    8(%rsi), %rsi
    jmp     .Lgi_loop
.Lgi_b_null:
    movq    %r8, %rsi
    jmp     .Lgi_loop
.Lgi_done:
    movq    %rdi, %rax
    ret
    .size   getIntersectionNode, .-getIntersectionNode

    .section .note.GNU-stack,"",@progbits