# 746. Min Cost Climbing Stairs（GAS 版）

[LeetCode](https://leetcode.com/problems/min-cost-climbing-stairs/)

## 思路

滚动 DP：dp[i] = cost[i] + min(dp[i-1], dp[i-2])，终点也可从倒数第二级跨过去。

## GAS 要点

- cmovg 取较小值，末轮再对 prev1/prev2 取一次 min。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
