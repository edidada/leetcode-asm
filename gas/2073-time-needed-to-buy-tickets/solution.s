# LeetCode 2073. Time Needed to Buy Tickets
# int timeRequiredToBuy(int *tickets, int ticketsSize, int k)
# 直接模拟排队：每一轮所有人依次买一张，第 k 个人买完即结束。
#
# System V AMD64 ABI: rdi = tickets, esi = ticketsSize, edx = k, 返回值 eax

    .text
    .globl  timeRequiredToBuy
    .type   timeRequiredToBuy, @function
timeRequiredToBuy:
    movl    %edx, %r8d              # k
    xorl    %r9d, %r9d              # 已用时间

.Ltt_outer:
    movl    (%rdi,%r8,4), %eax
    testl   %eax, %eax
    jz      .Ltt_done
    xorl    %ecx, %ecx              # 队列下标
.Ltt_inner:
    cmpl    %esi, %ecx
    jge     .Ltt_outer
    cmpl    $0, (%rdi,%rcx,4)
    jle     .Ltt_next
    decl    (%rdi,%rcx,4)
    incl    %r9d
    cmpl    %r8d, %ecx
    jne     .Ltt_next
    cmpl    $0, (%rdi,%r8,4)
    je      .Ltt_done
.Ltt_next:
    incl    %ecx
    jmp     .Ltt_inner

.Ltt_done:
    movl    %r9d, %eax
    ret
    .size   timeRequiredToBuy, .-timeRequiredToBuy

    .section .note.GNU-stack,"",@progbits