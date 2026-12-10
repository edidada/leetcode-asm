# LeetCode 495. Teemo Attacking
# int findPoisonedDuration(int *timeSeries, int timeSeriesSize, int duration)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = timeSeries, esi = size, edx = duration
# 相邻两次攻击的覆盖取 min(duration, 间隔)，末尾补一个完整 duration

    .text
    .globl  findPoisonedDuration
    .type   findPoisonedDuration, @function
findPoisonedDuration:
    testl   %esi, %esi
    jz      .Lpd_zero
    xorl    %r8d, %r8d              # 总时长
    xorl    %ecx, %ecx
.Lpd_loop:
    movl    %ecx, %r9d
    incl    %r9d
    cmpl    %esi, %r9d
    jge     .Lpd_tail
    movl    (%rdi,%r9,4), %r10d
    subl    (%rdi,%rcx,4), %r10d    # 攻击间隔
    cmpl    %edx, %r10d
    jle     .Lpd_add
    movl    %edx, %r10d
.Lpd_add:
    addl    %r10d, %r8d
    incl    %ecx
    jmp     .Lpd_loop
.Lpd_tail:
    addl    %edx, %r8d
    movl    %r8d, %eax
    ret
.Lpd_zero:
    xorl    %eax, %eax
    ret
    .size   findPoisonedDuration, .-findPoisonedDuration

    .section .note.GNU-stack,"",@progbits