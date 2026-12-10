# LeetCode 92. Reverse Linked List II
# struct ListNode *reverseBetween(struct ListNode *head, int left, int right)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = head, esi = left, edx = right
# 哑结点 + 头插法翻转 [left, right] 区间

    .text
    .globl  reverseBetween
    .type   reverseBetween, @function
reverseBetween:
    leaq    rb_dummy(%rip), %r8
    movq    %rdi, 8(%r8)
    movq    %r8, %r9                # prev = &dummy
    movl    %esi, %ecx
    decl    %ecx                    # left - 1 步到区间前驱
.Lrb_pre:
    testl   %ecx, %ecx
    jz      .Lrb_pre_done
    movq    8(%r9), %r9
    decl    %ecx
    jmp     .Lrb_pre
.Lrb_pre_done:
    movq    8(%r9), %r10            # 区间首结点（固定不动）
    movl    %edx, %r11d
    subl    %esi, %r11d             # 需要插入的次数 right - left
.Lrb_loop:
    testl   %r11d, %r11d
    jz      .Lrb_done
    movq    8(%r10), %rax           # cur = first->next
    movq    8(%rax), %rdx           # cur->next
    movq    %rdx, 8(%r10)           # first->next = cur->next
    movq    8(%r9), %rdx            # prev->next
    movq    %rdx, 8(%rax)           # cur->next = prev->next
    movq    %rax, 8(%r9)            # prev->next = cur
    decl    %r11d
    jmp     .Lrb_loop
.Lrb_done:
    movq    8(%r8), %rax
    ret
    .size   reverseBetween, .-reverseBetween

    .bss
    .align  8
rb_dummy:
    .zero   16

    .section .note.GNU-stack,"",@progbits