# LeetCode 1911. Maximum Alternating Subsequence Sum
# long long maxAlternatingSum(int *nums, int numsSize)
# 动态规划：even/odd 分别表示长度为偶数/奇数的子序列的最大交替和。
# 转移：new_even = max(even, odd + x)，new_odd = max(odd, even - x)。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  maxAlternatingSum
    .type   maxAlternatingSum, @function
maxAlternatingSum:
    xorl    %r8d, %r8d              # even = 0
    xorl    %r9d, %r9d              # odd = 0
    xorl    %ecx, %ecx
    testl   %esi, %esi
    jle     .Lma_done

.Lma_loop:
    movslq  (%rdi,%rcx,4), %rax
    movq    %r8, %r11               # 保存旧 even
    movq    %r9, %r10
    addq    %rax, %r10              # old odd + x
    cmpq    %r10, %r8
    cmovl   %r10, %r8               # even = max(even, odd + x)
    movq    %r11, %r10
    subq    %rax, %r10              # old even - x
    cmpq    %r10, %r9
    cmovl   %r10, %r9               # odd = max(odd, even - x)
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lma_loop

.Lma_done:
    movq    %r8, %rax
    ret
    .size   maxAlternatingSum, .-maxAlternatingSum

    .section .note.GNU-stack,"",@progbits