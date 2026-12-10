# LeetCode 322. Coin Change
# int coinChange(int *coins, int coinsSize, int amount)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = coins, esi = n, edx = amount
# 一维完全背包 DP：dp[a] = min(dp[a], dp[a - coin] + 1)

    .text
    .globl  coinChange
    .type   coinChange, @function
coinChange:
    leaq    cc_dp(%rip), %r8
    movl    $0, (%r8)
    movl    $1, %ecx
.Lcc_init:
    cmpl    %edx, %ecx
    jg      .Lcc_coins_setup
    movl    $100000000, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lcc_init
.Lcc_coins_setup:
    xorl    %ecx, %ecx
.Lcc_coin:
    cmpl    %esi, %ecx
    jge     .Lcc_done
    movl    (%rdi,%rcx,4), %r9d
    movl    %r9d, %r10d
.Lcc_cell:
    cmpl    %edx, %r10d
    jg      .Lcc_next_coin
    movl    %r10d, %eax
    subl    %r9d, %eax
    movl    (%r8,%rax,4), %r11d
    incl    %r11d
    cmpl    (%r8,%r10,4), %r11d
    jge     .Lcc_cell_next
    movl    %r11d, (%r8,%r10,4)
.Lcc_cell_next:
    incl    %r10d
    jmp     .Lcc_cell
.Lcc_next_coin:
    incl    %ecx
    jmp     .Lcc_coin
.Lcc_done:
    movl    (%r8,%rdx,4), %eax
    cmpl    $100000000, %eax
    jl      .Lcc_out
    movl    $-1, %eax
.Lcc_out:
    ret
    .size   coinChange, .-coinChange

    .bss
    .align  8
cc_dp:
    .zero   40004

    .section .note.GNU-stack,"",@progbits