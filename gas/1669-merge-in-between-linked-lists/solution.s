# LeetCode 1669. Merge In Between Linked Lists
# struct ListNode *mergeInBetween(struct ListNode *list1, int a, int b,
#                                 struct ListNode *list2)
# 找到第 a-1 个节点和第 b+1 个节点，把 list2 拼接进中间。
#
# ListNode: val 在偏移 0，next 在偏移 8
# System V AMD64 ABI: rdi = list1, esi = a, edx = b, rcx = list2

    .text
    .globl  mergeInBetween
    .type   mergeInBetween, @function
mergeInBetween:
    # prev = 第 a-1 个节点
    movq    %rdi, %r8
    movl    %esi, %r9d
    decl    %r9d
.Lmi_find_prev:
    testl   %r9d, %r9d
    jle     .Lmi_prev_done
    movq    8(%r8), %r8
    decl    %r9d
    jmp     .Lmi_find_prev

.Lmi_prev_done:
    # after = 第 b+1 个节点，从 list1 头开始走 b+1 步
    movq    %rdi, %r9
    movl    %edx, %r10d
    incl    %r10d
.Lmi_find_after:
    testl   %r10d, %r10d
    jle     .Lmi_after_done
    movq    8(%r9), %r9
    decl    %r10d
    jmp     .Lmi_find_after

.Lmi_after_done:
    movq    %rcx, 8(%r8)            # prev->next = list2
    movq    %rcx, %rax
.Lmi_find_tail:
    movq    8(%rax), %r10
    testq   %r10, %r10
    jz      .Lmi_splice
    movq    %r10, %rax
    jmp     .Lmi_find_tail

.Lmi_splice:
    movq    %r9, 8(%rax)            # list2 尾节点 -> after
    movq    %rdi, %rax
    ret
    .size   mergeInBetween, .-mergeInBetween

    .section .note.GNU-stack,"",@progbits