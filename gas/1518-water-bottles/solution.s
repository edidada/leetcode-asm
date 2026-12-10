# LeetCode 1518. Water Bottles
# int numWaterBottles(int numBottles, int numExchange)
# 模拟兑换过程：每 numExchange 个空瓶换一瓶新水，累加喝到的瓶数。
#
# System V AMD64 ABI: edi = numBottles, esi = numExchange, 返回值 eax

    .text
    .globl  numWaterBottles
    .type   numWaterBottles, @function
numWaterBottles:
    movl    %edi, %r9d              # total drunk
    movl    %edi, %r8d              # bottles currently held

.Lwb_loop:
    cmpl    %esi, %r8d
    jl      .Lwb_done
    movl    %r8d, %eax
    xorl    %edx, %edx
    divl    %esi                    # eax = new bottles, edx = leftover empties
    addl    %eax, %r9d              # drink the new bottles
    addl    %eax, %edx              # leftover + new empties
    movl    %edx, %r8d
    jmp     .Lwb_loop

.Lwb_done:
    movl    %r9d, %eax
    ret
    .size   numWaterBottles, .-numWaterBottles

    .section .note.GNU-stack,"",@progbits