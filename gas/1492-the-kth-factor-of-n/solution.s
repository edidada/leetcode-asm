# LeetCode 1492. The kth Factor of n
# int kthFactor(int n, int k)
# 从小到大枚举因子，找到第 k 个即返回，否则返回 -1。
#
# System V AMD64 ABI: edi = n, esi = k

    .text
    .globl  kthFactor
    .type   kthFactor, @function
kthFactor:
    xorl    %r9d, %r9d              # 已找到的因子个数
    movl    $1, %ecx                # 枚举的因子
.Lkf_loop:
    cmpl    %edi, %ecx
    jg      .Lkf_not_found
    movl    %edi, %eax
    xorl    %edx, %edx
    divl    %ecx
    testl   %edx, %edx
    jnz     .Lkf_next
    incl    %r9d
    cmpl    %esi, %r9d
    je      .Lkf_found
.Lkf_next:
    incl    %ecx
    jmp     .Lkf_loop

.Lkf_found:
    movl    %ecx, %eax
    ret
.Lkf_not_found:
    movl    $-1, %eax
    ret
    .size   kthFactor, .-kthFactor

    .section .note.GNU-stack,"",@progbits