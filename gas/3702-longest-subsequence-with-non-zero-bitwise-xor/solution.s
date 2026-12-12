# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3702. Longest Subsequence With Non-Zero Bitwise XOR
    # int longestSubsequence(int *nums, int numsSize)
    # 全是 0 -> 0；整体异或非 0 -> n；整体异或为 0 -> 去掉一个非零元素得 n-1。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl longestSubsequence
longestSubsequence:
    xorl %r8d, %r8d  # 整体异或
    xorl %r9d, %r9d  # 非零元素个数
    xorl %ecx, %ecx
.LlongestSubsequenceloop:
    cmpl %esi, %ecx
    jge .LlongestSubsequencecheck
    movl (%rdi,%rcx,4), %eax
    xorl %eax, %r8d
    testl %eax, %eax
    jz .LlongestSubsequencenext
    incl %r9d
.LlongestSubsequencenext:
    incl %ecx
    jmp .LlongestSubsequenceloop
.LlongestSubsequencecheck:
    xorl %eax, %eax
    testl %r9d, %r9d  # 全 0
    jz .LlongestSubsequencedone
    testl %r8d, %r8d
    jnz .LlongestSubsequencewhole
    movl %esi, %eax
    decl %eax  # n - 1
    jmp .LlongestSubsequencedone
.LlongestSubsequencewhole:
    movl %esi, %eax
.LlongestSubsequencedone:
    ret
    .section .note.GNU-stack,"",@progbits

