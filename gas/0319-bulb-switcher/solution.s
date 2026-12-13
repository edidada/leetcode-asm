# LeetCode 319. Bulb Switcher
# int bulbSwitch(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 答案是 floor(sqrt(n))。

    .text
    .globl  bulbSwitch
    .type   bulbSwitch, @function
bulbSwitch:
    xorl    %eax, %eax
    movslq  %edi, %rcx
.Lbs_loop:
    leaq    1(%rax), %rdx
    imulq   %rdx, %rdx
    cmpq    %rcx, %rdx
    jg      .Lbs_done
    incq    %rax
    jmp     .Lbs_loop
.Lbs_done:
    ret
    .size   bulbSwitch, .-bulbSwitch

    .section .note.GNU-stack,"",@progbits