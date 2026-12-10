# LeetCode 53. Maximum Subarray
# int maxSubArray(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# Kadane：cur = max(nums[i], cur + nums[i])

    .text
    .globl  maxSubArray
    .type   maxSubArray, @function
maxSubArray:
    movl    (%rdi), %eax            # best
    movl    %eax, %edx              # cur
    movl    $1, %ecx
.Lmsa_loop:
    cmpl    %esi, %ecx
    jge     .Lmsa_done
    movl    (%rdi,%rcx,4), %r8d
    leal    (%rdx,%r8), %r9d        # cur + x
    cmpl    %r8d, %r9d
    cmovl   %r8d, %r9d              # cur = max(cur + x, x)
    movl    %r9d, %edx
    cmpl    %eax, %edx
    cmovg   %edx, %eax              # best = max(best, cur)
    incl    %ecx
    jmp     .Lmsa_loop
.Lmsa_done:
    ret
    .size   maxSubArray, .-maxSubArray

    .section .note.GNU-stack,"",@progbits