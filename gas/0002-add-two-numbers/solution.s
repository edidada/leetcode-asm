# LeetCode 2. Add Two Numbers
# struct ListNode *addTwoNumbers(struct ListNode *l1, struct ListNode *l2)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = l1, rsi = l2, rax = 结果链表头
# 逐位相加 + 静态结点池（哑结点串起结果链）

    .text
    .globl  addTwoNumbers
    .type   addTwoNumbers, @function
addTwoNumbers:
    leaq    at_dummy(%rip), %r8     # 哑结点
    movq    $0, 8(%r8)
    movq    %r8, %r9                # tail = &dummy
    leaq    at_pool(%rip), %r10     # 下一个空闲结点
    xorl    %r11d, %r11d            # carry = 0
.Lat_loop:
    xorl    %ecx, %ecx              # 还有结点或进位则继续
    testq   %rdi, %rdi
    jz      .Lat_chk2
    movl    $1, %ecx
.Lat_chk2:
    testq   %rsi, %rsi
    jz      .Lat_chk_carry
    orl     $1, %ecx
.Lat_chk_carry:
    testl   %ecx, %ecx
    jnz     .Lat_more
    testl   %r11d, %r11d
    jz      .Lat_done
.Lat_more:
    movl    %r11d, %eax             # sum = carry
    testq   %rdi, %rdi
    jz      .Lat_skip1
    addl    (%rdi), %eax
    movq    8(%rdi), %rdi
.Lat_skip1:
    testq   %rsi, %rsi
    jz      .Lat_skip2
    addl    (%rsi), %eax
    movq    8(%rsi), %rsi
.Lat_skip2:
    xorl    %edx, %edx              # 新进位
    cmpl    $10, %eax
    jl      .Lat_store
    movl    $1, %edx
    subl    $10, %eax
.Lat_store:
    movl    %edx, %r11d
    movl    %eax, (%r10)            # node->val = sum % 10
    movq    $0, 8(%r10)             # node->next = NULL
    movq    %r10, 8(%r9)            # tail->next = node
    movq    %r10, %r9               # tail = node
    addq    $16, %r10
    jmp     .Lat_loop
.Lat_done:
    movq    8(%r8), %rax            # dummy.next
    ret
    .size   addTwoNumbers, .-addTwoNumbers

    .bss
    .align  8
at_dummy:
    .zero   16
at_pool:
    .zero   4096

    .section .note.GNU-stack,"",@progbits