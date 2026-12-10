# LeetCode 1708. Largest Subarray Length K
# int *largestSubarray(int *nums, int numsSize, int k, int *returnSize)
# 比较所有长度为 k 的子数组首元素，返回首元素最大（相同取最左）的子数组指针。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize

    .text
    .globl  largestSubarray
    .type   largestSubarray, @function
largestSubarray:
    movl    %edx, (%rcx)            # *returnSize = k
    xorl    %eax, %eax              # best start = 0
    movl    %esi, %r9d
    subl    %edx, %r9d              # last start = numsSize - k
    movl    $1, %r8d                # start = 1

.Lls_loop:
    cmpl    %r9d, %r8d
    jg      .Lls_done
    movl    (%rdi,%r8,4), %r10d
    cmpl    (%rdi,%rax,4), %r10d
    jle     .Lls_skip
    movl    %r8d, %eax

.Lls_skip:
    incl    %r8d
    jmp     .Lls_loop

.Lls_done:
    leaq    (%rdi,%rax,4), %rax     # 指向 nums[best]
    ret
    .size   largestSubarray, .-largestSubarray

    .section .note.GNU-stack,"",@progbits