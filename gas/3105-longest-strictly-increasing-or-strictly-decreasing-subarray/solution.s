# LeetCode 3105. Longest Strictly Increasing or Strictly Decreasing Subarray
# int longestMonotonicSubarray(int *nums, int numsSize)
# 一次遍历同时维护当前严格递增、严格递减的连续长度，并记录最大值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  longestMonotonicSubarray
    .type   longestMonotonicSubarray, @function
longestMonotonicSubarray:
    xorl    %eax, %eax              # best
    testl   %esi, %esi
    jle     .Llms_done
    movl    $1, %eax                # best = 1
    movl    $1, %ecx                # increasing run
    movl    $1, %edx                # decreasing run
    movl    $1, %r8d                # index

.Llms_loop:
    cmpl    %esi, %r8d
    jge     .Llms_done
    movl    (%rdi,%r8,4), %r9d      # current
    movl    -4(%rdi,%r8,4), %r10d   # previous

    cmpl    %r10d, %r9d
    jle     .Llms_not_increasing
    incl    %ecx
    jmp     .Llms_check_decreasing
.Llms_not_increasing:
    movl    $1, %ecx

.Llms_check_decreasing:
    cmpl    %r10d, %r9d
    jge     .Llms_not_decreasing
    incl    %edx
    jmp     .Llms_update
.Llms_not_decreasing:
    movl    $1, %edx

.Llms_update:
    cmpl    %eax, %ecx
    jle     .Llms_check_dec_best
    movl    %ecx, %eax
.Llms_check_dec_best:
    cmpl    %eax, %edx
    jle     .Llms_next
    movl    %edx, %eax
.Llms_next:
    incl    %r8d
    jmp     .Llms_loop

.Llms_done:
    ret
    .size   longestMonotonicSubarray, .-longestMonotonicSubarray

    .section .note.GNU-stack,"",@progbits