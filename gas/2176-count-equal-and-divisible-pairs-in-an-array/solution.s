# LeetCode 2176. Count Equal and Divisible Pairs in an Array
# int countPairsDivisible(int *nums, int numsSize, int k)
# 枚举所有 i 小于 j，同时满足 nums[i] 等于 nums[j] 且 (i*j) 能被 k 整除。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

    .text
    .globl  countPairsDivisible
    .type   countPairsDivisible, @function
countPairsDivisible:
    movl    %edx, %r11d             # 保存 k
    xorl    %r9d, %r9d              # 计数
    xorl    %ecx, %ecx              # i
.Lcp_outer:
    leal    1(%rcx), %r8d           # j = i + 1
.Lcp_inner:
    cmpl    %esi, %r8d
    jge     .Lcp_next_i
    movl    (%rdi,%rcx,4), %eax
    cmpl    (%rdi,%r8,4), %eax
    jne     .Lcp_next_j
    movl    %ecx, %eax
    imull   %r8d, %eax              # i * j
    xorl    %edx, %edx
    divl    %r11d
    testl   %edx, %edx
    jnz     .Lcp_next_j
    incl    %r9d
.Lcp_next_j:
    incl    %r8d
    jmp     .Lcp_inner
.Lcp_next_i:
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lcp_outer
    movl    %r9d, %eax
    ret
    .size   countPairsDivisible, .-countPairsDivisible

    .section .note.GNU-stack,"",@progbits