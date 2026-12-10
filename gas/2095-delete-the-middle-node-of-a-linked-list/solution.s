# LeetCode 2095. Delete the Middle Node of a Linked List
# struct ListNode *deleteMiddle(struct ListNode *head)
# 快慢指针：快指针每次两步，慢指针一步，同时记录慢指针的前驱。
# 删除慢指针指向的节点；只有一个节点时返回 NULL。
#
# ListNode: val 在偏移 0，next 在偏移 8

    .text
    .globl  deleteMiddle
    .type   deleteMiddle, @function
deleteMiddle:
    testq   %rdi, %rdi
    jz      .Ldm_null
    movq    8(%rdi), %rax
    testq   %rax, %rax
    jz      .Ldm_null

    xorl    %edx, %edx              # prev = NULL
    movq    %rdi, %rax              # slow
    movq    %rdi, %rcx              # fast
.Ldm_loop:
    testq   %rcx, %rcx
    jz      .Ldm_remove
    movq    8(%rcx), %r8            # fast->next
    testq   %r8, %r8
    jz      .Ldm_remove
    movq    %rax, %rdx              # prev = slow
    movq    8(%rax), %rax           # slow = slow->next
    movq    8(%r8), %rcx            # fast = fast->next->next
    jmp     .Ldm_loop

.Ldm_remove:
    movq    8(%rax), %r8            # slow->next
    movq    %r8, 8(%rdx)            # prev->next = slow->next
    movq    %rdi, %rax
    ret

.Ldm_null:
    xorl    %eax, %eax
    ret
    .size   deleteMiddle, .-deleteMiddle

    .section .note.GNU-stack,"",@progbits