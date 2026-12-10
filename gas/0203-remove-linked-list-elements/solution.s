# LeetCode 203. Remove Linked List Elements
# struct ListNode *removeElements(struct ListNode *head, int val)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = head, esi = val, 返回值 rax
# 先跳过头部目标值，再用前驱指针就地摘除

    .text
    .globl  removeElements
    .type   removeElements, @function
removeElements:
.Lre2_skip:
    testq   %rdi, %rdi
    jz      .Lre2_ret
    movl    (%rdi), %eax
    cmpl    %esi, %eax
    jne     .Lre2_body
    movq    8(%rdi), %rdi
    jmp     .Lre2_skip
.Lre2_body:
    movq    %rdi, %rax
.Lre2_loop:
    movq    8(%rax), %rcx
    testq   %rcx, %rcx
    jz      .Lre2_ret
    movl    (%rcx), %edx
    cmpl    %esi, %edx
    jne     .Lre2_cont
    movq    8(%rcx), %rdx
    movq    %rdx, 8(%rax)           # 跳过该结点
    jmp     .Lre2_loop
.Lre2_cont:
    movq    %rcx, %rax
    jmp     .Lre2_loop
.Lre2_ret:
    movq    %rdi, %rax
    ret
    .size   removeElements, .-removeElements

    .section .note.GNU-stack,"",@progbits