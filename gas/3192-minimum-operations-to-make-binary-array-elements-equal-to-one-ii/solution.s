# LeetCode 3192. Minimum Operations to Make Binary Array Elements Equal to One II
# int minOperations(int *nums, int numsSize)
# 操作是翻转一个后缀。从左到右维护当前翻转次数的奇偶性：
# 若当前元素的有效值不是 1，就再翻转一次后缀。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minOperations
    .type   minOperations, @function
minOperations:
    xorl    %eax, %eax              # 操作次数
    xorl    %ecx, %ecx              # 当前后缀翻转奇偶性
    xorl    %edx, %edx              # 下标
.Lmo2_loop:
    cmpl    %esi, %edx
    jge     .Lmo2_done
    movl    (%rdi,%rdx,4), %r8d
    xorl    %ecx, %r8d
    testl   %r8d, %r8d
    jnz     .Lmo2_next
    xorl    $1, %ecx
    incl    %eax
.Lmo2_next:
    incl    %edx
    jmp     .Lmo2_loop
.Lmo2_done:
    ret
    .size   minOperations, .-minOperations

    .section .note.GNU-stack,"",@progbits