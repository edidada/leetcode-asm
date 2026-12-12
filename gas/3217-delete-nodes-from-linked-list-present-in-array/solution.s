# LeetCode 3217. Delete Nodes From Linked List Present in Array
# struct ListNode *modifiedList(int *nums, int numsSize, struct ListNode *head)
# 用布尔标记数组记录要删除的值，再用哨兵节点做一次删除遍历。
# ListNode 布局：val 在 0，next 在 8。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = head, 返回值 rax

    .text
    .globl  modifiedList
    .type   modifiedList, @function
modifiedList:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %r12
    movq    %rdx, %r13
    leaq    mlk(%rip), %rbx
    movq    %rbx, %rdi
    movl    $100005, %ecx
    xorl    %eax, %eax
    cld
    rep stosb
    xorl    %ecx, %ecx
.Lml_mk:
    cmpl    %esi, %ecx
    jge     .Lml_mkd
    movslq  %ecx, %rax
    movl    (%r12,%rax,4), %edx
    movslq  %edx, %rdx
    movb    $1, (%rbx,%rdx)
    incl    %ecx
    jmp     .Lml_mk
.Lml_mkd:
    subq    $16, %rsp
    movq    %r13, 8(%rsp)           # 哨兵 -> head
    movq    %rsp, %r12              # prev = 哨兵
    movq    %r13, %rcx
.Lml_lp:
    testq   %rcx, %rcx
    jz      .Lml_d
    movl    (%rcx), %eax
    cltq
    cmpb    $0, (%rbx,%rax)
    je      .Lml_keep
    movq    8(%rcx), %rax
    movq    %rax, 8(%r12)
    jmp     .Lml_nx
.Lml_keep:
    movq    %rcx, %r12
.Lml_nx:
    movq    8(%rcx), %rcx
    jmp     .Lml_lp
.Lml_d:
    movq    8(%rsp), %rax
    addq    $16, %rsp
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   modifiedList, .-modifiedList

    .bss
mlk:
    .zero   100005

    .section .note.GNU-stack,"",@progbits