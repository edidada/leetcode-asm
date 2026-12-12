# LeetCode 25. Reverse Nodes in k-Group
# struct ListNode *reverseKGroup(struct ListNode *head, int k)
#
# 哑结点 + 每组先探到第 k 个节点，记下 groupNext，就地反转这一段，
# 再把 groupPrev.next 指向原第 k 个、并把 groupPrev 推到段尾。
#
# System V AMD64 ABI: rdi = head, esi = k

    .text
    .globl reverseKGroup
    .type reverseKGroup, @function
reverseKGroup:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $16, %rsp

    movl    %esi, %r12d             # k
    movq    $0, (%rsp)
    movq    %rdi, 8(%rsp)           # dummy.next = head
    movq    %rsp, %rbx              # groupPrev = dummy

    cmpl    $1, %r12d
    jle     .Ldone

.Lgroup:
    movq    %rbx, %r13              # kth = groupPrev
    xorl    %ecx, %ecx
.Lprobe:
    cmpl    %r12d, %ecx
    jge     .Lprobe_ok
    movq    8(%r13), %r13
    testq   %r13, %r13
    jz      .Ldone
    incl    %ecx
    jmp     .Lprobe
.Lprobe_ok:
    movq    8(%r13), %r14           # groupNext
    movq    %r14, %r15              # prev = groupNext
    movq    8(%rbx), %rcx           # cur = groupPrev.next
.Lrev:
    cmpq    %r14, %rcx
    je      .Lrev_done
    movq    8(%rcx), %rdx
    movq    %r15, 8(%rcx)
    movq    %rcx, %r15
    movq    %rdx, %rcx
    jmp     .Lrev
.Lrev_done:
    movq    8(%rbx), %rax           # 原段首 → 反转后段尾
    movq    %r13, 8(%rbx)           # groupPrev.next = kth
    movq    %rax, %rbx              # groupPrev = 段尾
    jmp     .Lgroup

.Ldone:
    movq    8(%rsp), %rax
    addq    $16, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size reverseKGroup, .-reverseKGroup

    .section .note.GNU-stack,"",@progbits
