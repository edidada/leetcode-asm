# LeetCode 485. Max Consecutive Ones
# int findMaxConsecutiveOnes(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 扫描数组，维护当前连续 1 的长度与最大值

    .text
    .globl  findMaxConsecutiveOnes
    .type   findMaxConsecutiveOnes, @function
findMaxConsecutiveOnes:
    xorl    %eax, %eax              # best
    xorl    %edx, %edx              # current
    xorl    %ecx, %ecx              # index
.Lmc_loop:
    cmpl    %esi, %ecx
    jge     .Lmc_done
    cmpl    $0, (%rdi,%rcx,4)
    je      .Lmc_reset
    incl    %edx
    cmpl    %eax, %edx
    cmovg   %edx, %eax
    jmp     .Lmc_next
.Lmc_reset:
    xorl    %edx, %edx
.Lmc_next:
    incl    %ecx
    jmp     .Lmc_loop
.Lmc_done:
    ret
    .size   findMaxConsecutiveOnes, .-findMaxConsecutiveOnes

    .section .note.GNU-stack,"",@progbits