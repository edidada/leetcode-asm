# LeetCode 2130. Maximum Twin Sum of a Linked List
# int pairSum(struct ListNode *head)
# 把链表的值复制到数组，再用双指针从两端向中间求最大和。
#
# ListNode: val 在偏移 0，next 在偏移 8

    .text
    .globl  pairSum
    .type   pairSum, @function
pairSum:
    leaq    twin_values(%rip), %r8
    xorl    %ecx, %ecx              # 节点数

.Lps_copy:
    testq   %rdi, %rdi
    jz      .Lps_copied
    movl    (%rdi), %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    movq    8(%rdi), %rdi
    jmp     .Lps_copy

.Lps_copied:
    movl    $0x80000000, %eax       # best = INT_MIN
    xorl    %edx, %edx              # left
    leal    -1(%rcx), %esi          # right

.Lps_loop:
    cmpl    %esi, %edx
    jge     .Lps_done
    movl    (%r8,%rdx,4), %r9d
    movl    (%r8,%rsi,4), %r10d
    addl    %r10d, %r9d
    cmpl    %r9d, %eax
    cmovl   %r9d, %eax
    incl    %edx
    decl    %esi
    jmp     .Lps_loop

.Lps_done:
    ret
    .size   pairSum, .-pairSum

    .bss
    .align  4
twin_values:
    .zero   400000

    .section .note.GNU-stack,"",@progbits