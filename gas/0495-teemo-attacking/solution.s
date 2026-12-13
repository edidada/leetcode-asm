# LeetCode 495. Teemo Attacking
# int findPoisonedDuration(int *timeSeries, int timeSeriesSize, int duration)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 相邻两次攻击间隔小于 duration 时只累加间隔，否则累加完整 duration。

    .text
    .globl  findPoisonedDuration
    .type   findPoisonedDuration, @function
findPoisonedDuration:
    testl   %esi, %esi
    jz      .Lta_zero
    movl    %edx, %r9d
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lta_loop:
    leal    1(%rcx), %r8d
    cmpl    %esi, %r8d
    jge     .Lta_last
    movl    4(%rdi,%rcx,4), %r10d
    subl    (%rdi,%rcx,4), %r10d
    cmpl    %r9d, %r10d
    jge     .Lta_full
    addl    %r10d, %eax
    jmp     .Lta_next
.Lta_full:
    addl    %r9d, %eax
    jmp     .Lta_next
.Lta_last:
    addl    %r9d, %eax
.Lta_next:
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lta_loop
    ret
.Lta_zero:
    xorl    %eax, %eax
    ret
    .size   findPoisonedDuration, .-findPoisonedDuration

    .section .note.GNU-stack,"",@progbits
