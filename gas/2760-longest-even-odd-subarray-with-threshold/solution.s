# LeetCode 2760. Longest Even Odd Subarray With Threshold
# int longestAlternatingSubarray(int *nums, int numsSize, int threshold)
# 枚举每个起点 l：要求 nums[l] 为偶数且不超过 threshold；
# 然后向右扩展，相邻元素奇偶性必须不同且都不超过 threshold。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = threshold

    .text
    .globl  longestAlternatingSubarray
    .type   longestAlternatingSubarray, @function
longestAlternatingSubarray:
    xorl    %eax, %eax              # 最长长度
    xorl    %ecx, %ecx              # 起点 l

.Llas_outer:
    cmpl    %esi, %ecx
    jge     .Llas_done

    movl    (%rdi,%rcx,4), %r8d
    cmpl    %edx, %r8d
    jg      .Llas_next_l
    testl   $1, %r8d
    jnz     .Llas_next_l            # 起点必须是偶数

    movl    $1, %r9d                # 当前长度
    movl    %ecx, %r10d             # 当前下标

.Llas_inner:
    incl    %r10d
    cmpl    %esi, %r10d
    jge     .Llas_check
    movl    (%rdi,%r10,4), %r11d
    cmpl    %edx, %r11d
    jg      .Llas_check
    xorl    -4(%rdi,%r10,4), %r11d
    testl   $1, %r11d
    jz      .Llas_check              # 奇偶性相同，不能扩展
    incl    %r9d
    jmp     .Llas_inner

.Llas_check:
    cmpl    %eax, %r9d
    jle     .Llas_next_l
    movl    %r9d, %eax

.Llas_next_l:
    incl    %ecx
    jmp     .Llas_outer

.Llas_done:
    ret
    .size   longestAlternatingSubarray, .-longestAlternatingSubarray

    .section .note.GNU-stack,"",@progbits