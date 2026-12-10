# LeetCode 1599. Maximum Profit of Operating a Centennial Wheel
# int minOperationsMaxProfit(int *customers, int customersSize,
#                            int boardingCost, int runningCost)
# 按轮次模拟：每轮先到达一批游客，最多让 4 人上轮，更新累计利润。
# 利润首次或再次变大时记录轮数，最终利润不为正返回 -1。
#
# System V AMD64 ABI: rdi = customers, esi = customersSize,
#                     edx = boardingCost, ecx = runningCost

    .text
    .globl  minOperationsMaxProfit
    .type   minOperationsMaxProfit, @function
minOperationsMaxProfit:
    pushq   %r12
    pushq   %r13

    movl    %edx, %r10d             # boardingCost
    movl    %ecx, %r11d             # runningCost
    xorl    %r8d, %r8d              # waiting
    xorl    %r9d, %r9d              # 已到达的批次下标
    xorl    %eax, %eax              # 当前利润
    xorl    %ecx, %ecx              # 轮数
    xorl    %r12d, %r12d            # 最大利润
    movl    $-1, %r13d              # 最大利润对应轮数

.Lmp_loop:
    cmpl    %esi, %r9d
    jge     .Lmp_check_idle
    addl    (%rdi,%r9,4), %r8d
    incl    %r9d
    jmp     .Lmp_board

.Lmp_check_idle:
    testl   %r8d, %r8d
    je      .Lmp_done               # 没有等待游客，也没有新游客

.Lmp_board:
    movl    %r8d, %edx
    cmpl    $4, %edx
    jle     .Lmp_take_ok
    movl    $4, %edx                # 每轮最多 4 人
.Lmp_take_ok:
    subl    %edx, %r8d

    imull   %r10d, %edx
    subl    %r11d, %edx             # 本轮收益
    addl    %edx, %eax
    incl    %ecx

    cmpl    %r12d, %eax
    jle     .Lmp_loop
    movl    %eax, %r12d
    movl    %ecx, %r13d
    jmp     .Lmp_loop

.Lmp_done:
    movl    %r13d, %eax
    popq    %r13
    popq    %r12
    ret
    .size   minOperationsMaxProfit, .-minOperationsMaxProfit

    .section .note.GNU-stack,"",@progbits