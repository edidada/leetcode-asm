# LeetCode 1732. Find the Highest Altitude
# int largestAltitude(int *gain, int gainSize)
# 从海拔 0 开始累加 gain，过程中记录最大海拔。
#
# System V AMD64 ABI: rdi = gain, esi = gainSize

    .text
    .globl  largestAltitude
    .type   largestAltitude, @function
largestAltitude:
    xorl    %eax, %eax              # max altitude
    xorl    %edx, %edx              # current altitude
    xorl    %ecx, %ecx              # i = 0

.Lla_loop:
    cmpl    %esi, %ecx
    jge     .Lla_done
    addl    (%rdi,%rcx,4), %edx
    cmpl    %edx, %eax
    cmovl   %edx, %eax
    incl    %ecx
    jmp     .Lla_loop

.Lla_done:
    ret
    .size   largestAltitude, .-largestAltitude

    .section .note.GNU-stack,"",@progbits