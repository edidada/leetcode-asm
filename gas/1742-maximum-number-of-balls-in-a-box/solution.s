# LeetCode 1742. Maximum Number of Balls in a Box
# int countBalls(int lowLimit, int highLimit)
# 统计每个盒子（球编号的数位和）中的球数，返回最大值。
#
# System V AMD64 ABI: edi = lowLimit, esi = highLimit

    .text
    .globl  countBalls
    .type   countBalls, @function
countBalls:
    leaq    ball_counts(%rip), %r8
    xorl    %ecx, %ecx
    xorl    %eax, %eax

.Lcb_zero:
    cmpl    $128, %ecx
    jge     .Lcb_setup
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lcb_zero

.Lcb_setup:
    movl    %edi, %r9d              # current ball number
    xorl    %r11d, %r11d            # max count

.Lcb_outer:
    cmpl    %esi, %r9d
    jg      .Lcb_done
    movl    %r9d, %eax
    xorl    %r10d, %r10d            # digit sum

.Lcb_digits:
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx
    addl    %edx, %r10d
    testl   %eax, %eax
    jnz     .Lcb_digits

    incl    (%r8,%r10,4)
    movl    (%r8,%r10,4), %eax
    cmpl    %r11d, %eax
    cmovg   %eax, %r11d
    incl    %r9d
    jmp     .Lcb_outer

.Lcb_done:
    movl    %r11d, %eax
    ret
    .size   countBalls, .-countBalls

    .bss
    .align  4
ball_counts:
    .zero   512

    .section .note.GNU-stack,"",@progbits