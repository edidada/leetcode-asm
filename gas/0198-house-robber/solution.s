# LeetCode 198. House Robber
# int rob(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# cur = max(prev1, prev2 + nums[i])

    .text
    .globl  rob
    .type   rob, @function
rob:
    testl   %esi, %esi
    jle     .Lhr_zero
    xorl    %eax, %eax              # prev2
    xorl    %edx, %edx              # prev1
    xorl    %ecx, %ecx              # i
.Lhr_loop:
    movl    (%rdi,%rcx,4), %r8d
    leal    (%rax,%r8), %r9d        # prev2 + nums[i]
    cmpl    %edx, %r9d
    cmovl   %edx, %r9d              # cur = max(candidate, prev1)
    movl    %edx, %eax              # prev2 = prev1
    movl    %r9d, %edx              # prev1 = cur
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lhr_loop
    movl    %edx, %eax
    ret
.Lhr_zero:
    xorl    %eax, %eax
    ret
    .size   rob, .-rob

    .section .note.GNU-stack,"",@progbits