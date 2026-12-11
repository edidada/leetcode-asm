# LeetCode 2733. Neither Minimum nor Maximum
# int findNonMinOrMax(int *nums, int numsSize)
# 长度小于 3 时不存在这样的数，返回 -1；否则取前三个数的中位数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  findNonMinOrMax
    .type   findNonMinOrMax, @function
findNonMinOrMax:
    cmpl    $3, %esi
    jl      .Lfnm_none

    movl    (%rdi), %eax
    movl    4(%rdi), %ecx
    movl    8(%rdi), %edx

    movl    %eax, %r8d              # 最大值
    cmpl    %r8d, %ecx
    cmovgl  %ecx, %r8d
    cmpl    %r8d, %edx
    cmovgl  %edx, %r8d

    movl    %eax, %r9d              # 最小值
    cmpl    %r9d, %ecx
    cmovll  %ecx, %r9d
    cmpl    %r9d, %edx
    cmovll  %edx, %r9d

    addl    %ecx, %eax
    addl    %edx, %eax
    subl    %r8d, %eax
    subl    %r9d, %eax              # 中位数 = 三数之和 - 最大 - 最小
    ret

.Lfnm_none:
    movl    $-1, %eax
    ret
    .size   findNonMinOrMax, .-findNonMinOrMax

    .section .note.GNU-stack,"",@progbits