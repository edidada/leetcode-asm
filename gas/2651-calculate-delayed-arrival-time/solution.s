# LeetCode 2651. Calculate Delayed Arrival Time
# int findDelayedArrivalTime(int arrivalTime, int delayedTime)
# 到达时间对 24 取模。
#
# System V AMD64 ABI: edi = arrivalTime, esi = delayedTime, 返回值 eax

    .text
    .globl  findDelayedArrivalTime
    .type   findDelayedArrivalTime, @function
findDelayedArrivalTime:
    leal    (%rdi,%rsi), %eax
    xorl    %edx, %edx
    movl    $24, %ecx
    divl    %ecx
    movl    %edx, %eax
    ret
    .size   findDelayedArrivalTime, .-findDelayedArrivalTime

    .section .note.GNU-stack,"",@progbits