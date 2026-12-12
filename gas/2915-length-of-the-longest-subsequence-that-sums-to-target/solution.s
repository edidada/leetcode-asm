# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2915. Length of the Longest Subsequence That Sums to Target
    # int lengthOfLongestSubsequence(int* nums, int numsSize, int target)
    #
    .bss
    .balign 4
dp9c:
    .zero 1024 * 4
    .text
    .globl lengthOfLongestSubsequence
lengthOfLongestSubsequence:
    leaq dp9c(%rip), %r8
    xorl %ecx, %ecx
.LlengthOfLongestSubsequencez:
    cmpl $1024, %ecx
    jge .LlengthOfLongestSubsequencezd
    movl $-1, (%r8,%rcx,4)
    incl %ecx
    jmp .LlengthOfLongestSubsequencez
.LlengthOfLongestSubsequencezd:
    movl $0, (%r8)
    xorl %r9d, %r9d
.LlengthOfLongestSubsequenceol:
    cmpl %esi, %r9d
    jge .LlengthOfLongestSubsequenceold
    movslq %r9d, %rax
    movl (%rdi,%rax,4), %r10d
    movl %edx, %ecx
.LlengthOfLongestSubsequencesl:
    cmpl %r10d, %ecx
    jl .LlengthOfLongestSubsequencesld
    movl %ecx, %eax
    subl %r10d, %eax
    movslq %eax, %rax
    movl (%r8,%rax,4), %r11d
    cmpl $0, %r11d
    jl .LlengthOfLongestSubsequencesn
    incl %r11d
    movslq %ecx, %rax
    cmpl (%r8,%rax,4), %r11d
    jle .LlengthOfLongestSubsequencesn
    movl %r11d, (%r8,%rax,4)
.LlengthOfLongestSubsequencesn:
    decl %ecx
    jmp .LlengthOfLongestSubsequencesl
.LlengthOfLongestSubsequencesld:
    incl %r9d
    jmp .LlengthOfLongestSubsequenceol
.LlengthOfLongestSubsequenceold:
    movslq %edx, %rdx
    movl (%r8,%rdx,4), %eax
    ret
    .section .note.GNU-stack,"",@progbits

