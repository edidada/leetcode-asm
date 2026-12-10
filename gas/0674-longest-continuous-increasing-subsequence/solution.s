# LeetCode 674. Longest Continuous Increasing Subsequence
# int findLengthOfLCIS(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 一次扫描，维护当前连续递增长度与最大长度

    .text
    .globl  findLengthOfLCIS
    .type   findLengthOfLCIS, @function
findLengthOfLCIS:
    testl   %esi, %esi
    jle     .Llcis_zero
    movl    $1, %eax                # best
    movl    $1, %edx                # current
    movl    $1, %ecx
.Llcis_loop:
    cmpl    %esi, %ecx
    jge     .Llcis_done
    movl    (%rdi,%rcx,4), %r8d
    cmpl    -4(%rdi,%rcx,4), %r8d
    jle     .Llcis_reset
    incl    %edx
    jmp     .Llcis_update
.Llcis_reset:
    movl    $1, %edx
.Llcis_update:
    cmpl    %eax, %edx
    cmovg   %edx, %eax
    incl    %ecx
    jmp     .Llcis_loop
.Llcis_done:
    ret
.Llcis_zero:
    xorl    %eax, %eax
    ret
    .size   findLengthOfLCIS, .-findLengthOfLCIS

    .section .note.GNU-stack,"",@progbits