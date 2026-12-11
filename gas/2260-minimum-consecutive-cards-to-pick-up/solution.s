# LeetCode 2260. Minimum Consecutive Cards to Pick Up
# int minimumCardPickup(int *cards, int cardsSize)
# 用「上次出现位置」表记录每张牌最近一次出现的下标；
# 再次遇到同一张牌时，用当前下标减去上次下标再加一得到区间长度，
# 取所有区间长度的最小值。用调用代号避免每次清空大数组。
#
# System V AMD64 ABI: rdi = cards, esi = cardsSize, 返回值 eax

    .text
    .globl  minimumCardPickup
    .type   minimumCardPickup, @function
minimumCardPickup:
    incl    card_gen(%rip)
    movl    card_gen(%rip), %r8d        # 本次调用的代号
    leaq    card_last_pos(%rip), %r9
    leaq    card_seen_gen(%rip), %r10
    movl    $-1, %eax                   # best = 无解
    xorl    %ecx, %ecx                  # i = 0

.Lmcp_loop:
    cmpl    %esi, %ecx
    jge     .Lmcp_done
    movl    (%rdi,%rcx,4), %edx         # card = cards[i]
    cmpl    %r8d, (%r10,%rdx,4)
    jne     .Lmcp_no_prev
    movl    %ecx, %r11d
    subl    (%r9,%rdx,4), %r11d
    incl    %r11d                       # dist = i - last + 1
    cmpl    $-1, %eax
    je      .Lmcp_take
    cmpl    %eax, %r11d
    jge     .Lmcp_no_prev
.Lmcp_take:
    movl    %r11d, %eax

.Lmcp_no_prev:
    movl    %ecx, (%r9,%rdx,4)
    movl    %r8d, (%r10,%rdx,4)
    incl    %ecx
    jmp     .Lmcp_loop

.Lmcp_done:
    ret
    .size   minimumCardPickup, .-minimumCardPickup

    .bss
    .align  4
card_last_pos:
    .zero   4000004
    .align  4
card_seen_gen:
    .zero   4000004
    .align  4
card_gen:
    .zero   4

    .section .note.GNU-stack,"",@progbits