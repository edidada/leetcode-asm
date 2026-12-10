# 322. Coin Change（GAS 版）

[LeetCode](https://leetcode.com/problems/coin-change/)

## 思路

一维完全背包 DP：dp[a] = min(dp[a], dp[a - coin] + 1)。

## GAS 要点

- 初值 100000000 充当无穷，最后仍为该值则返回 -1。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(amount*coins)
- 空间：O(amount)
