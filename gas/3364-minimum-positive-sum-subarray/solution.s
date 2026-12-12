# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3364. Minimum Positive Sum Subarray
    # int minimumSumSubarray(int *nums, int numsSize, int l, int r)
    # 枚举起点，向后再枚举长度 1..r，对长度在 [l, r] 内的正和取最小。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = l, ecx = r
    .text
    .globl minimumSumSubarray
minimumSumSubarray:
    movl $2147483647, %r10d  # best = INT_MAX
    xorl %r8d, %r8d  # 起点 i
.LminimumSumSubarrayouter:
    cmpl %esi, %r8d
    jge .LminimumSumSubarraydone
    xorl %r9d, %r9d  # 窗口和
    movl $1, %r11d  # 窗口长度
.LminimumSumSubarrayinner:
    cmpl %ecx, %r11d
    jg .LminimumSumSubarraynext_start
    leal -1(%r8,%r11,1), %eax
    cmpl %esi, %eax
    jge .LminimumSumSubarraynext_start  # 超出数组范围
    addl (%rdi,%rax,4), %r9d
    cmpl %edx, %r11d
    jl .LminimumSumSubarraycontinue  # 长度小于 l
    testl %r9d, %r9d
    jle .LminimumSumSubarraycontinue  # 只考虑正和
    cmpl %r10d, %r9d
    cmovll %r9d, %r10d
.LminimumSumSubarraycontinue:
    incl %r11d
    jmp .LminimumSumSubarrayinner
.LminimumSumSubarraynext_start:
    incl %r8d
    jmp .LminimumSumSubarrayouter
.LminimumSumSubarraydone:
    cmpl $2147483647, %r10d
    jne .LminimumSumSubarrayret
    movl $-1, %r10d  # 不存在正和子数组
.LminimumSumSubarrayret:
    movl %r10d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

