# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3282. Reach End of Array With Max Score
    # long long findMaximumScore(int *nums, int numsSize)
    # 路径每覆盖一步 p，贡献来自路径上不超过 p 的最大 nums 值，
    # 因此答案 = sum_{p=0}^{n-2} max(nums[0..p])。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax
    .text
    .globl findMaximumScore
findMaximumScore:
    xorl %eax, %eax  # 答案
    xorl %ecx, %ecx  # i
    movl $2147483648, %edx  # 前缀最大值（支持负数）
    leal -1(%rsi), %r8d
.LfindMaximumScoreloop:
    cmpl %r8d, %ecx
    jge .LfindMaximumScoredone
    movl (%rdi,%rcx,4), %r9d
    cmpl %edx, %r9d
    jle .LfindMaximumScorenomax
    movl %r9d, %edx
.LfindMaximumScorenomax:
    movslq %edx, %r10
    addq %r10, %rax
    incl %ecx
    jmp .LfindMaximumScoreloop
.LfindMaximumScoredone:
    ret
    .section .note.GNU-stack,"",@progbits

