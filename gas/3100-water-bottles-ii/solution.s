# LeetCode 3100. Water Bottles II
# int maxBottlesDrunk(int numBottles, int numExchange)
# 直接模拟：喝掉当前所有满瓶，用空瓶兑换新瓶，兑换所需的空瓶数递增。
#
# System V AMD64 ABI: edi = numBottles, esi = numExchange, 返回值 eax

    .text
    .globl  maxBottlesDrunk
    .type   maxBottlesDrunk, @function
maxBottlesDrunk:
    movl    %edi, %eax              # 已喝瓶数
    movl    %edi, %ecx              # 空瓶数
    movl    %esi, %edx              # 当前兑换所需空瓶数
.Lmbd_loop:
    cmpl    %edx, %ecx
    jl      .Lmbd_done
    subl    %edx, %ecx              # 用掉空瓶
    incl    %eax                    # 喝掉兑换到的一瓶
    incl    %ecx                    # 产生一个新空瓶
    incl    %edx                    # 下次兑换要求加 1
    jmp     .Lmbd_loop
.Lmbd_done:
    ret
    .size   maxBottlesDrunk, .-maxBottlesDrunk

    .section .note.GNU-stack,"",@progbits