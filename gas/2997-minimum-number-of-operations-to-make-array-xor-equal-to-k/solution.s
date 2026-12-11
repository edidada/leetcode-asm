# LeetCode 2997. Minimum Number of Operations to Make Array XOR Equal to K
# int minOperationsXor(int *nums, int numsSize, int k)
# 先求所有元素的异或和，答案就是 (xor ^ k) 的二进制中 1 的个数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  minOperationsXor
    .type   minOperationsXor, @function
minOperationsXor:
    xorl    %eax, %eax              # xor_sum = 0
    xorl    %ecx, %ecx              # i = 0

.Lmx_loop:
    cmpl    %esi, %ecx
    jge     .Lmx_done
    xorl    (%rdi,%rcx,4), %eax
    incl    %ecx
    jmp     .Lmx_loop

.Lmx_done:
    xorl    %edx, %eax              # 需要翻转的位
    xorl    %ecx, %ecx              # popcount
.Lmx_count:
    testl   %eax, %eax
    jz      .Lmx_result
    movl    %eax, %r8d
    decl    %r8d
    andl    %r8d, %eax              # 清除最低位的 1
    incl    %ecx
    jmp     .Lmx_count

.Lmx_result:
    movl    %ecx, %eax
    ret
    .size   minOperationsXor, .-minOperationsXor

    .section .note.GNU-stack,"",@progbits