# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1493. Longest Subarray of 1's After Deleting One Element
    # int longestSubarray(int* nums, int numsSize)
    #
    # 滑动窗口维护"至多含 1 个 0"的最长区间，答案再减 1（删掉那个元素）。
    .text
    .globl longestSubarray
longestSubarray:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    movl %esi, %r12d
    xorl %r8d, %r8d  # l
    xorl %r9d, %r9d  # 0 的个数
    xorl %r10d, %r10d  # 最长窗口
    xorl %ecx, %ecx
.LlongestSubarrayl:
    cmpl %r12d, %ecx
    jge .LlongestSubarraydn
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    testl %edx, %edx
    jnz .LlongestSubarraysw
    incl %r9d
.LlongestSubarraysw:
    cmpl $1, %r9d
    jle .LlongestSubarrayswd
    movslq %r8d, %rax
    cmpl $0, (%rbx,%rax,4)
    jne .LlongestSubarrayswn
    decl %r9d
.LlongestSubarrayswn:
    incl %r8d
    jmp .LlongestSubarraysw
.LlongestSubarrayswd:
    movl %ecx, %eax
    subl %r8d, %eax
    incl %eax
    cmpl %r10d, %eax
    jle .LlongestSubarraynx
    movl %eax, %r10d
.LlongestSubarraynx:
    incl %ecx
    jmp .LlongestSubarrayl
.LlongestSubarraydn:
    movl %r10d, %eax
    decl %eax
    cmpl $0, %eax
    jge .LlongestSubarrayret
    xorl %eax, %eax
.LlongestSubarrayret:
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

