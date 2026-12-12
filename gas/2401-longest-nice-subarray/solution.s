# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2401. Longest Nice Subarray
    # int longestNiceSubarray(int* nums, int numsSize)
    #
    # 窗口内所有元素两两 AND 为 0，等价于窗口内所有元素按位 OR 结果中没有任何一位重复出现。
    # 滑动窗口维护 OR 掩码即可。
    .text
    .globl longestNiceSubarray
longestNiceSubarray:
    pushq %rbx
    xorl %eax, %eax  # best
    xorl %r8d, %r8d  # mask
    xorl %r9d, %r9d  # left
    xorl %r10d, %r10d  # right
.LlongestNiceSubarrayl:
    cmpl %esi, %r10d
    jge .LlongestNiceSubarrayld
    movslq %r10d, %r11
    movl (%rdi,%r11,4), %edx  # v
.LlongestNiceSubarrayw:
    movl %r8d, %ecx
    andl %edx, %ecx
    jz .LlongestNiceSubarraywd
    movslq %r9d, %r11
    movl (%rdi,%r11,4), %ecx
    xorl %ecx, %r8d  # 移出左端
    incl %r9d
    jmp .LlongestNiceSubarrayw
.LlongestNiceSubarraywd:
    orl %edx, %r8d
    movl %r10d, %ecx
    subl %r9d, %ecx
    incl %ecx  # 窗口长度
    cmpl %eax, %ecx
    jle .LlongestNiceSubarraynx
    movl %ecx, %eax
.LlongestNiceSubarraynx:
    incl %r10d
    jmp .LlongestNiceSubarrayl
.LlongestNiceSubarrayld:
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

