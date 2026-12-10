# LeetCode 1558. Minimum Numbers of Function Calls to Make Target Array
# int minOperationsArray(int *nums, int numsSize)
# 从 0 构造 target：每个二进制 1 需要一次加一，最高位的位数减一对应全局翻倍次数。
# 因此答案 = 所有元素 popcount 之和 + (最大二进制位数 - 1)。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  minOperationsArray
    .type   minOperationsArray, @function
minOperationsArray:
    xorl    %eax, %eax              # 答案
    xorl    %r8d, %r8d              # 最大二进制位数
    xorl    %ecx, %ecx              # 下标
.Lma_loop:
    cmpl    %esi, %ecx
    jge     .Lma_finish
    movl    (%rdi,%rcx,4), %edx
    xorl    %r9d, %r9d              # 当前元素的位数
.Lma_bit:
    testl   %edx, %edx
    jz      .Lma_bits_done
    movl    %edx, %r10d
    andl    $1, %r10d
    addl    %r10d, %eax             # 统计 1 的个数
    incl    %r9d
    shrl    $1, %edx
    jmp     .Lma_bit
.Lma_bits_done:
    cmpl    %r8d, %r9d
    jle     .Lma_next
    movl    %r9d, %r8d
.Lma_next:
    incl    %ecx
    jmp     .Lma_loop

.Lma_finish:
    testl   %r8d, %r8d
    jz      .Lma_ret
    decl    %r8d
    addl    %r8d, %eax              # 加上全局翻倍次数
.Lma_ret:
    ret
    .size   minOperationsArray, .-minOperationsArray

    .section .note.GNU-stack,"",@progbits