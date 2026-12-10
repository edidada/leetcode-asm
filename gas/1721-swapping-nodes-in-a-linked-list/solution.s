# LeetCode 1721. Swapping Nodes in a Linked List
# struct ListNode *swapNodes(struct ListNode *head, int k)
# 找到正数第 k 个节点，再求链表长度，定位倒数第 k 个节点，交换两者的值。
#
# ListNode: val 在偏移 0，next 在偏移 8
# System V AMD64 ABI: rdi = head, esi = k, 返回值 rax = head

    .text
    .globl  swapNodes
    .type   swapNodes, @function
swapNodes:
    # first = 正数第 k 个节点
    movq    %rdi, %r8
    movl    %esi, %ecx
    decl    %ecx
.Lsn_find_first:
    testl   %ecx, %ecx
    jz      .Lsn_first_done
    movq    8(%r8), %r8
    decl    %ecx
    jmp     .Lsn_find_first

.Lsn_first_done:
    # 求链表长度
    movq    %rdi, %r9
    xorl    %eax, %eax
.Lsn_len_loop:
    testq   %r9, %r9
    jz      .Lsn_len_done
    incl    %eax
    movq    8(%r9), %r9
    jmp     .Lsn_len_loop

.Lsn_len_done:
    # second = 正数第 n-k+1 个节点，即从头走 n-k 步
    movl    %eax, %ecx
    subl    %esi, %ecx
    movq    %rdi, %r9
.Lsn_find_second:
    testl   %ecx, %ecx
    jz      .Lsn_swap
    movq    8(%r9), %r9
    decl    %ecx
    jmp     .Lsn_find_second

.Lsn_swap:
    movl    (%r8), %eax
    movl    (%r9), %edx
    movl    %edx, (%r8)
    movl    %eax, (%r9)
    movq    %rdi, %rax
    ret
    .size   swapNodes, .-swapNodes

    .section .note.GNU-stack,"",@progbits