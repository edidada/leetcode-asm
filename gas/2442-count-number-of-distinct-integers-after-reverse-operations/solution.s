# LeetCode 2442. Count Number of Distinct Integers After Reverse Operations
# int countDistinctIntegers(int *nums, int numsSize)
# 用布尔集合记录原数组中的数和它们反转后的数，统计不同值的个数。
# 数值不超过 10^6，反转结果也不会超过 10^6。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  countDistinctIntegers
    .type   countDistinctIntegers, @function
countDistinctIntegers:
    leaq    distinct_integers_set(%rip), %r8
    xorl    %ecx, %ecx
.Lci_zero:
    cmpl    $1000001, %ecx
    jge     .Lci_process
    movb    $0, (%r8,%rcx)
    incl    %ecx
    jmp     .Lci_zero

.Lci_process:
    xorl    %r9d, %r9d              # 不同值个数
    xorl    %ecx, %ecx              # 数组下标
    movl    $10, %r10d
.Lci_outer:
    cmpl    %esi, %ecx
    jge     .Lci_done
    movl    (%rdi,%rcx,4), %eax

    cmpb    $0, (%r8,%rax)          # 原数
    jne     .Lci_skip_original
    movb    $1, (%r8,%rax)
    incl    %r9d
.Lci_skip_original:
    xorl    %r11d, %r11d            # 反转后的数
    testl   %eax, %eax
    jz      .Lci_skip_reverse
.Lci_reverse:
    xorl    %edx, %edx
    divl    %r10d
    imull   $10, %r11d
    addl    %edx, %r11d
    testl   %eax, %eax
    jnz     .Lci_reverse

    cmpb    $0, (%r8,%r11)
    jne     .Lci_skip_reverse
    movb    $1, (%r8,%r11)
    incl    %r9d
.Lci_skip_reverse:
    incl    %ecx
    jmp     .Lci_outer

.Lci_done:
    movl    %r9d, %eax
    ret
    .size   countDistinctIntegers, .-countDistinctIntegers

    .bss
distinct_integers_set:
    .zero   1000001

    .section .note.GNU-stack,"",@progbits