# LeetCode 1863. Sum of All Subset XOR Totals
# int subsetXORSum(int *nums, int numsSize)
# 所有子集异或值之和等于所有元素的按位或再乘以 2^(n-1)。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  subsetXORSum
    .type   subsetXORSum, @function
subsetXORSum:
    xorl    %eax, %eax              # OR of all values
    testl   %esi, %esi
    jle     .Lsx_done
    xorl    %ecx, %ecx

.Lsx_loop:
    cmpl    %esi, %ecx
    jge     .Lsx_shift
    orl     (%rdi,%rcx,4), %eax
    incl    %ecx
    jmp     .Lsx_loop

.Lsx_shift:
    movl    %esi, %ecx
    decl    %ecx
    shll    %cl, %eax               # multiply by 2^(n-1)

.Lsx_done:
    ret
    .size   subsetXORSum, .-subsetXORSum

    .section .note.GNU-stack,"",@progbits