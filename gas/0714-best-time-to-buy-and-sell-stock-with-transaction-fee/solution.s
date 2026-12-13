# LeetCode 714. Best Time to Buy and Sell Stock with Transaction Fee
# int maxProfit714(int *prices, int pricesSize, int fee)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  maxProfit714
    .type   maxProfit714, @function
maxProfit714:
    testl   %esi, %esi
    jle     .Lpf_zero
    movslq  (%rdi), %r8
    negq    %r8
    xorq    %r9, %r9
    movslq  %edx, %r11
    movl    $1, %ecx
.Lpf_loop:
    cmpl    %esi, %ecx
    jge     .Lpf_done
    movslq  (%rdi,%rcx,4), %r10
    movq    %r8, %rax
    addq    %r10, %rax
    subq    %r11, %rax
    cmpq    %r9, %rax
    jle     .Lpf_c1
    movq    %rax, %r9
.Lpf_c1:
    movq    %r9, %rax
    subq    %r10, %rax
    cmpq    %r8, %rax
    jle     .Lpf_c2
    movq    %rax, %r8
.Lpf_c2:
    incl    %ecx
    jmp     .Lpf_loop
.Lpf_done:
    movq    %r9, %rax
    ret
.Lpf_zero:
    xorl    %eax, %eax
    ret
    .size   maxProfit714, .-maxProfit714

    .section .note.GNU-stack,"",@progbits
