# LeetCode 2816. Double a Number Represented as a Linked List
# struct ListNode *doubleIt(struct ListNode *head)
# 先反转链表，从低位开始乘 2 并处理进位，再反转回来。
#
# System V AMD64 ABI: rdi = head, 返回值 rax

    .text
    .globl  doubleIt
    .type   doubleIt, @function
doubleIt:
    pushq   %rbx
    movq    %rdi, %rbx

    call    .Lreverse_list
    movq    %rax, %rbx              # 反转后的头（最低位）

    xorl    %ecx, %ecx              # 进位
    movq    %rbx, %r9               # 当前节点
    movq    %rbx, %r10              # 前一个节点
.Ldi_loop:
    testq   %r9, %r9
    jz      .Ldi_after
    movl    (%r9), %eax
    addl    %eax, %eax
    addl    %ecx, %eax
    xorl    %edx, %edx
    movl    $10, %r11d
    divl    %r11d                   # eax = 进位, edx = 当前位
    movl    %edx, (%r9)
    movl    %eax, %ecx
    movq    %r9, %r10
    movq    8(%r9), %r9
    jmp     .Ldi_loop

.Ldi_after:
    testl   %ecx, %ecx
    jz      .Ldi_reverse_back
    leaq    double_carry_node(%rip), %r8
    movl    %ecx, (%r8)
    movq    $0, 8(%r8)
    movq    %r8, 8(%r10)

.Ldi_reverse_back:
    movq    %rbx, %rdi
    call    .Lreverse_list
    popq    %rbx
    ret
    .size   doubleIt, .-doubleIt

# struct ListNode *reverse_list(struct ListNode *head)
.Lreverse_list:
    xorl    %eax, %eax
.Lrl_loop:
    testq   %rdi, %rdi
    jz      .Lrl_done
    movq    8(%rdi), %rdx
    movq    %rax, 8(%rdi)
    movq    %rdi, %rax
    movq    %rdx, %rdi
    jmp     .Lrl_loop
.Lrl_done:
    ret

    .bss
    .align  8
double_carry_node:
    .zero   16                      # 最高位进位使用的新节点

    .section .note.GNU-stack,"",@progbits