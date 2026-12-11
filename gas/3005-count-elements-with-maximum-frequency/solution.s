# LeetCode 3005. Count Elements With Maximum Frequency
# int maxFrequencyElements(int *nums, int numsSize)
# 统计每个值的出现次数，找出最大频次，再把所有等于最大频次的计数相加。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  maxFrequencyElements
    .type   maxFrequencyElements, @function
maxFrequencyElements:
    leaq    frequency_counts(%rip), %r8

    xorl    %eax, %eax
.Lmfe_zero:
    cmpl    $101, %eax
    jge     .Lmfe_count
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lmfe_zero

.Lmfe_count:
    xorl    %ecx, %ecx              # index
    xorl    %r9d, %r9d              # max frequency
.Lmfe_count_loop:
    cmpl    %esi, %ecx
    jge     .Lmfe_sum_init
    movl    (%rdi,%rcx,4), %edx
    incl    (%r8,%rdx,4)
    movl    (%r8,%rdx,4), %r10d
    cmpl    %r9d, %r10d
    jle     .Lmfe_count_next
    movl    %r10d, %r9d
.Lmfe_count_next:
    incl    %ecx
    jmp     .Lmfe_count_loop

.Lmfe_sum_init:
    xorl    %eax, %eax              # total
    xorl    %ecx, %ecx
.Lmfe_sum_loop:
    cmpl    $101, %ecx
    jge     .Lmfe_done
    movl    (%r8,%rcx,4), %edx
    cmpl    %r9d, %edx
    jne     .Lmfe_sum_next
    addl    %edx, %eax
.Lmfe_sum_next:
    incl    %ecx
    jmp     .Lmfe_sum_loop

.Lmfe_done:
    ret
    .size   maxFrequencyElements, .-maxFrequencyElements

    .bss
    .align  4
frequency_counts:
    .zero   404

    .section .note.GNU-stack,"",@progbits