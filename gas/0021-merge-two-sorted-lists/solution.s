# LeetCode 21. Merge Two Sorted Lists
# struct ListNode *mergeTwoLists(struct ListNode *list1, struct ListNode *list2)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = list1, rsi = list2, 返回值 rax
# 栈上哑结点 + 尾指针归并（ListNode: val 偏移 0, next 偏移 8）

    .text
    .globl  mergeTwoLists
    .type   mergeTwoLists, @function
mergeTwoLists:
    subq    $16, %rsp
    movq    $0, (%rsp)              # dummy.val
    movq    $0, 8(%rsp)             # dummy.next = NULL
    movq    %rsp, %r8               # tail = &dummy
.Lmg_loop:
    testq   %rdi, %rdi
    jz      .Lmg_list2
    testq   %rsi, %rsi
    jz      .Lmg_list1
    movl    (%rdi), %eax
    cmpl    (%rsi), %eax
    jg      .Lmg_take2
.Lmg_take1:
    movq    %rdi, 8(%r8)
    movq    %rdi, %r8
    movq    8(%rdi), %rdi
    jmp     .Lmg_loop
.Lmg_take2:
    movq    %rsi, 8(%r8)
    movq    %rsi, %r8
    movq    8(%rsi), %rsi
    jmp     .Lmg_loop
.Lmg_list1:
    movq    %rdi, 8(%r8)
    jmp     .Lmg_done
.Lmg_list2:
    movq    %rsi, 8(%r8)
.Lmg_done:
    movq    8(%rsp), %rax
    addq    $16, %rsp
    ret
    .size   mergeTwoLists, .-mergeTwoLists

    .section .note.GNU-stack,"",@progbits