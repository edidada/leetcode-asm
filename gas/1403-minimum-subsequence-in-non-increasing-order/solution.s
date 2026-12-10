# LeetCode 1403. Minimum Subsequence in Non-Increasing Order
# int *minSubsequence(int *nums, int numsSize, int *returnSize)
# 将数组降序排序，依次取前缀，直到前缀和严格大于剩余元素之和。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  minSubsequence
    .type   minSubsequence, @function
minSubsequence:
    leaq    minsub_result(%rip), %r11
    testl   %esi, %esi
    jle     .Lms_empty

    xorl    %ecx, %ecx
.Lms_copy:
    cmpl    %esi, %ecx
    jge     .Lms_sort_setup
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%r11,%rcx,4)
    incl    %ecx
    jmp     .Lms_copy

.Lms_sort_setup:
    xorl    %ecx, %ecx
.Lms_sort_outer:
    movl    %esi, %eax
    decl    %eax
    cmpl    %eax, %ecx
    jge     .Lms_total_setup
    movl    %ecx, %r8d              # 最大元素下标
    movl    %ecx, %r9d
    incl    %r9d
.Lms_sort_inner:
    cmpl    %esi, %r9d
    jge     .Lms_sort_swap
    movl    (%r11,%r9,4), %eax
    cmpl    (%r11,%r8,4), %eax
    jle     .Lms_sort_skip
    movl    %r9d, %r8d
.Lms_sort_skip:
    incl    %r9d
    jmp     .Lms_sort_inner
.Lms_sort_swap:
    movl    (%r11,%rcx,4), %eax
    movl    (%r11,%r8,4), %r10d
    movl    %r10d, (%r11,%rcx,4)
    movl    %eax, (%r11,%r8,4)
    incl    %ecx
    jmp     .Lms_sort_outer

.Lms_total_setup:
    xorl    %r8d, %r8d              # 总和
    xorl    %ecx, %ecx
.Lms_total_loop:
    cmpl    %esi, %ecx
    jge     .Lms_prefix_setup
    addl    (%r11,%rcx,4), %r8d
    incl    %ecx
    jmp     .Lms_total_loop

.Lms_prefix_setup:
    xorl    %r9d, %r9d              # 前缀和
    xorl    %ecx, %ecx
.Lms_prefix_loop:
    cmpl    %esi, %ecx
    jge     .Lms_done
    addl    (%r11,%rcx,4), %r9d
    incl    %ecx
    leal    (%r9,%r9), %eax
    cmpl    %r8d, %eax
    jle     .Lms_prefix_loop

.Lms_done:
    movl    %ecx, (%rdx)
    movq    %r11, %rax
    ret

.Lms_empty:
    movl    $0, (%rdx)
    movq    %r11, %rax
    ret
    .size   minSubsequence, .-minSubsequence

    .bss
    .align  4
minsub_result:
    .zero   4000

    .section .note.GNU-stack,"",@progbits