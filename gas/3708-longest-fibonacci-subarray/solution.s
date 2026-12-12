# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3708. Longest Fibonacci Subarray
    # int longestSubarray(int *nums, int numsSize)
    # 扫描时维护以当前位置结尾的最长斐波那契子数组长度：满足 a[i] = a[i-1] + a[i-2] 就加一，否则重置为 2。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl longestSubarray
longestSubarray:
    cmpl $3, %esi
    jge .LlongestSubarraygo
    movl %esi, %eax
    ret
.LlongestSubarraygo:
    movl $2, %r8d  # 以当前元素结尾的长度
    movl $2, %r9d  # 答案
    movl $2, %ecx
.LlongestSubarrayloop:
    cmpl %esi, %ecx
    jge .LlongestSubarraydone
    movslq (%rdi,%rcx,4), %rax
    movslq -4(%rdi,%rcx,4), %rdx
    movslq -8(%rdi,%rcx,4), %r10
    addq %r10, %rdx
    cmpq %rdx, %rax
    jne .LlongestSubarrayreset
    incl %r8d
    jmp .LlongestSubarrayupd
.LlongestSubarrayreset:
    movl $2, %r8d
.LlongestSubarrayupd:
    cmpl %r9d, %r8d
    jle .LlongestSubarraynext
    movl %r8d, %r9d
.LlongestSubarraynext:
    incl %ecx
    jmp .LlongestSubarrayloop
.LlongestSubarraydone:
    movl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

