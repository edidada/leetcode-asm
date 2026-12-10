# LeetCode 19. Remove Nth Node From End of List
# struct ListNode *removeNthFromEnd(struct ListNode *head, int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = head, esi = n, 返回值 rax
# 哑结点 + 快慢指针：快指针先走 n 步

    .text
    .globl  removeNthFromEnd
    .type   removeNthFromEnd, @function
removeNthFromEnd:
    leaq    rn_dummy(%rip), %r8
    movq    %rdi, 8(%r8)            # dummy.next = head
    movq    %r8, %r9                # slow = &dummy
    movq    %r8, %r10               # fast = &dummy
    movl    %esi, %ecx
.Lrn_pre:
    movq    8(%r10), %r10
    decl    %ecx
    jnz     .Lrn_pre
.Lrn_loop:
    movq    8(%r10), %r11
    testq   %r11, %r11
    jz      .Lrn_remove
    movq    %r11, %r10
    movq    8(%r9), %r9
    jmp     .Lrn_loop
.Lrn_remove:
    movq    8(%r9), %r11            # 待删结点
    movq    8(%r11), %r11           # 它的后继
    movq    %r11, 8(%r9)            # slow->next = 后继
    movq    8(%r8), %rax            # 新头
    ret
    .size   removeNthFromEnd, .-removeNthFromEnd

    .bss
    .align  8
rn_dummy:
    .zero   16

    .section .note.GNU-stack,"",@progbits