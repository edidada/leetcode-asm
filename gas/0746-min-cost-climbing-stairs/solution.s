# LeetCode 746. Min Cost Climbing Stairs
# int minCostClimbingStairs(int *cost, int costSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = cost, esi = costSize, 返回值 eax
# 滚动 DP：dp[i] = cost[i] + min(dp[i-1], dp[i-2])

    .text
    .globl  minCostClimbingStairs
    .type   minCostClimbingStairs, @function
minCostClimbingStairs:
    movl    (%rdi), %eax            # prev2 = cost[0]
    movl    4(%rdi), %edx           # prev1 = cost[1]
    movl    $2, %ecx
.Lmccs_loop:
    cmpl    %esi, %ecx
    jge     .Lmccs_done
    movl    %edx, %r8d
    cmpl    %eax, %r8d
    cmovg   %eax, %r8d              # min(prev1, prev2)
    addl    (%rdi,%rcx,4), %r8d
    movl    %edx, %eax
    movl    %r8d, %edx
    incl    %ecx
    jmp     .Lmccs_loop
.Lmccs_done:
    movl    %edx, %r8d
    cmpl    %eax, %r8d
    cmovg   %eax, %r8d              # 终点也可从倒数第二级直接跨过去
    movl    %r8d, %eax
    ret
    .size   minCostClimbingStairs, .-minCostClimbingStairs

    .section .note.GNU-stack,"",@progbits