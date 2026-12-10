# LeetCode 2058. Find the Minimum and Maximum Number of Nodes Between
#             Critical Points
# int *nodesBetweenCriticalPoints(struct ListNode *head, int *returnSize)
# 遍历链表，记录所有局部极值点的下标，相邻极值点距离的最小值即为答案的
# 最小值，首尾极值点距离为最大值。
#
# System V AMD64 ABI: rdi = head, rsi = returnSize

    .text
    .globl  nodesBetweenCriticalPoints
    .type   nodesBetweenCriticalPoints, @function
nodesBetweenCriticalPoints:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rsi, %r12              # returnSize
    movl    $1, %r13d               # node index
    movl    $-1, %r14d              # first critical index
    movl    $-1, %r15d              # last critical index
    movl    $0x7fffffff, %r8d       # min distance
    xorl    %r9d, %r9d              # critical count
    movq    %rdi, %rbx              # current node
    testq   %rbx, %rbx
    jz      .Lnc_finish
    movl    (%rbx), %r10d           # previous value
    movq    8(%rbx), %rbx           # next node

.Lnc_loop:
    testq   %rbx, %rbx
    jz      .Lnc_finish
    movq    8(%rbx), %rax
    testq   %rax, %rax
    jz      .Lnc_finish
    movl    (%rbx), %ecx            # current value

    cmpl    %ecx, %r10d
    je      .Lnc_advance
    jl      .Lnc_test_max

    # previous 大于 current：局部极小需要 current 小于 next
    cmpl    (%rax), %ecx
    jge     .Lnc_advance
    jmp     .Lnc_critical

.Lnc_test_max:
    # previous 小于 current：局部极大需要 current 大于 next
    cmpl    (%rax), %ecx
    jle     .Lnc_advance

.Lnc_critical:
    cmpl    $-1, %r14d
    jne     .Lnc_have_first
    movl    %r13d, %r14d
    jmp     .Lnc_set_last
.Lnc_have_first:
    movl    %r13d, %eax
    subl    %r15d, %eax
    cmpl    %r8d, %eax
    jge     .Lnc_set_last
    movl    %eax, %r8d
.Lnc_set_last:
    movl    %r13d, %r15d
    incl    %r9d

.Lnc_advance:
    movl    %ecx, %r10d
    movq    8(%rbx), %rbx
    incl    %r13d
    jmp     .Lnc_loop

.Lnc_finish:
    leaq    critical_result(%rip), %rax
    cmpl    $2, %r9d
    jl      .Lnc_none
    movl    %r8d, (%rax)
    movl    %r15d, %ecx
    subl    %r14d, %ecx
    movl    %ecx, 4(%rax)
    jmp     .Lnc_return
.Lnc_none:
    movl    $-1, (%rax)
    movl    $-1, 4(%rax)
.Lnc_return:
    movl    $2, (%r12)
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   nodesBetweenCriticalPoints, .-nodesBetweenCriticalPoints

    .bss
    .align  4
critical_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits