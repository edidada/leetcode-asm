# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2871. Split Array Into Maximum Number of Subarrays
    # int maxSubarrays(int* nums, int numsSize)
    #
    .text
    .globl maxSubarrays
maxSubarrays:
    movl $-1, %r8d  # 当前段的按位与
    xorl %r9d, %r9d  # 段数
    xorl %ecx, %ecx
.LmaxSubarraysl:
    cmpl %esi, %ecx
    jge .LmaxSubarraysld
    movslq %ecx, %rax
    andl (%rdi,%rax,4), %r8d
    jnz .LmaxSubarraysnx
    incl %r9d
    movl $-1, %r8d
.LmaxSubarraysnx:
    incl %ecx
    jmp .LmaxSubarraysl
.LmaxSubarraysld:
    movl %r9d, %eax
    testl %eax, %eax
    jnz .LmaxSubarraysr
    movl $1, %eax
.LmaxSubarraysr:
    ret
    .section .note.GNU-stack,"",@progbits

