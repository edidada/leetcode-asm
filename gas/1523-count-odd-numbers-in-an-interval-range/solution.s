# LeetCode 1523. Count Odd Numbers in an Interval Range
# int countOdds(int low, int high)
# [0, high] 中奇数个数为 (high + 1) / 2，[0, low-1] 中奇数个数为 low / 2，
# 两者相减即为 [low, high] 中奇数个数。
#
# System V AMD64 ABI: edi = low, esi = high, 返回值 eax

    .text
    .globl  countOdds
    .type   countOdds, @function
countOdds:
    leal    1(%rsi), %eax
    sarl    $1, %eax                # (high + 1) / 2
    movl    %edi, %ecx
    sarl    $1, %ecx                # low / 2
    subl    %ecx, %eax
    ret
    .size   countOdds, .-countOdds

    .section .note.GNU-stack,"",@progbits