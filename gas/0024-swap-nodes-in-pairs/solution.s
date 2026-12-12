# LeetCode 24. Swap Nodes in Pairs
# struct ListNode *swapPairs(struct ListNode *head)
#
# 哑结点 + 每次处理两个节点：prev->first->second 变成 prev->second->first。
#
# System V AMD64 ABI: rdi = head

    .text
    .globl swapPairs
    .type swapPairs, @function
swapPairs:
    pushq   %rbx
    subq    $16, %rsp

    movq    $0, (%rsp)              # dummy.val
    movq    %rdi, 8(%rsp)           # dummy.next = head
    movq    %rsp, %rbx              # prev

.Lloop:
    movq    8(%rbx), %rax           # first
    testq   %rax, %rax
    jz      .Ldone
    movq    8(%rax), %rcx           # second
    testq   %rcx, %rcx
    jz      .Ldone

    movq    8(%rcx), %rdx           # second.next
    movq    %rcx, 8(%rbx)           # prev.next = second
    movq    %rdx, 8(%rax)           # first.next = second.next
    movq    %rax, 8(%rcx)           # second.next = first
    movq    %rax, %rbx              # prev = first
    jmp     .Lloop

.Ldone:
    movq    8(%rsp), %rax
    addq    $16, %rsp
    popq    %rbx
    ret
    .size swapPairs, .-swapPairs

    .section .note.GNU-stack,"",@progbits
