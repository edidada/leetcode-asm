# LeetCode 4130. Time Needed to Receive Candy
# int candyDistribution(int numAdults, int numChildren)
#
# 每 5 分钟开一袋 12 颗：先按 4 颗给成人、8 颗给儿童分发，
# 某个队列人数不足时，多出的糖果全给另一个队列。
# 儿童队列里 Bob 排在最后，所以只要儿童队列被清空，Bob 就已经拿到糖果。
# 直接按轮模拟即可（numAdults, numChildren <= 100）。
#
# System V AMD64 ABI: edi = numAdults, esi = numChildren
# GAS (AT&T syntax)

    .text
    .globl  candyDistribution
    .type   candyDistribution, @function
candyDistribution:
    movl    %edi, %eax              # a = 成人剩余
    leal    1(%rsi), %ecx           # c = 儿童剩余（含 Bob）
    xorl    %edx, %edx              # t = 分钟
.Las_round:
    testl   %ecx, %ecx
    jle     .Las_done
    movl    %eax, %r8d              # sa = min(a, 4)
    cmpl    $4, %r8d
    jle     .Las_sa_ok
    movl    $4, %r8d
.Las_sa_ok:
    movl    %ecx, %r9d              # sc = min(c, 8)
    cmpl    $8, %r9d
    jle     .Las_sc_ok
    movl    $8, %r9d
.Las_sc_ok:
    movl    $12, %r10d
    subl    %r8d, %r10d
    subl    %r9d, %r10d             # left = 12 - sa - sc

    cmpl    $8, %ecx
    jge     .Las_adult_short
    # 儿童不足 8 人：余下的糖果给成人
    movl    %eax, %r11d
    subl    %r8d, %r11d
    cmpl    %r10d, %r11d
    jle     .Las_give_a
    movl    %r10d, %r11d
.Las_give_a:
    addl    %r11d, %r8d
    jmp     .Las_served
.Las_adult_short:
    cmpl    $4, %eax
    jge     .Las_served
    # 成人不足 4 人：余下的糖果给儿童
    movl    %ecx, %r11d
    subl    %r9d, %r11d
    cmpl    %r10d, %r11d
    jle     .Las_give_c
    movl    %r10d, %r11d
.Las_give_c:
    addl    %r11d, %r9d
.Las_served:
    subl    %r8d, %eax
    subl    %r9d, %ecx
    testl   %ecx, %ecx
    jle     .Las_done
    addl    $5, %edx
    jmp     .Las_round
.Las_done:
    movl    %edx, %eax
    ret

    .section .note.GNU-stack,"",@progbits
