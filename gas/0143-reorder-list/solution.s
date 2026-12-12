# LeetCode 143. Reorder List
# void reorderList(struct ListNode *head)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 快慢指针找中点 -> 断开并反转后半段 -> 两段交替拼接。

    .text
    .globl  reorderList
    .type   reorderList, @function
reorderList:
    testq   %rdi, %rdi
    je      .Lrl_ret
    cmpq    $0, 8(%rdi)
    je      .Lrl_ret

    movq    %rdi, %r8
    movq    %rdi, %r9
.Lrl_mid:
    movq    8(%r9), %rax
    testq   %rax, %rax
    jz      .Lrl_midd
    movq    8(%rax), %rax
    testq   %rax, %rax
    jz      .Lrl_midd
    movq    8(%r8), %r8
    movq    %rax, %r9
    jmp     .Lrl_mid
.Lrl_midd:
    movq    8(%r8), %r10
    movq    $0, 8(%r8)

    xorq    %r11, %r11
.Lrl_rev:
    testq   %r10, %r10
    jz      .Lrl_revd
    movq    8(%r10), %rax
    movq    %r11, 8(%r10)
    movq    %r10, %r11
    movq    %rax, %r10
    jmp     .Lrl_rev
.Lrl_revd:
    movq    %rdi, %r8
.Lrl_mg:
    testq   %r11, %r11
    jz      .Lrl_ret
    movq    8(%r8), %rax
    movq    8(%r11), %r10
    movq    %r11, 8(%r8)
    movq    %rax, 8(%r11)
    movq    %rax, %r8
    movq    %r10, %r11
    jmp     .Lrl_mg
.Lrl_ret:
    ret
    .size   reorderList, .-reorderList

    .section .note.GNU-stack,"",@progbits