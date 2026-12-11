# LeetCode 2419. Longest Subarray With Maximum Bitwise AND
# int longestSubarray(int *nums, int numsSize)
# 子数组按位与的最大值一定等于数组最大值，
# 因此答案是最大值连续出现的最长长度。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  longestSubarray
    .type   longestSubarray, @function
longestSubarray:
    # 先找最大值
    xorl    %r8d, %r8d
    xorl    %ecx, %ecx
.Lls_max_loop:
    cmpl    %esi, %ecx
    jge     .Lls_run_setup
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r8d, %eax
    jle     .Lls_max_next
    movl    %eax, %r8d
.Lls_max_next:
    incl    %ecx
    jmp     .Lls_max_loop

.Lls_run_setup:
    xorl    %r9d, %r9d              # 当前连续长度
    xorl    %r10d, %r10d            # 最长连续长度
    xorl    %ecx, %ecx
.Lls_run_loop:
    cmpl    %esi, %ecx
    jge     .Lls_done
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r8d, %eax
    jne     .Lls_reset
    incl    %r9d
    cmpl    %r10d, %r9d
    jle     .Lls_run_next
    movl    %r9d, %r10d
    jmp     .Lls_run_next
.Lls_reset:
    xorl    %r9d, %r9d
.Lls_run_next:
    incl    %ecx
    jmp     .Lls_run_loop

.Lls_done:
    movl    %r10d, %eax
    ret
    .size   longestSubarray, .-longestSubarray

    .section .note.GNU-stack,"",@progbits