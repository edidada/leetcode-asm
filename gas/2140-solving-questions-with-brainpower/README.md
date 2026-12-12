# 2140. Solving Questions With Brainpower（GAS 版）

[LeetCode](https://leetcode.com/problems/solving-questions-with-brainpower/)

## 思路

从后往前 DP，`dp[i]` 表示从第 `i` 题开始能拿到的最大分：

`dp[i] = max(dp[i+1], points[i] + dp[min(n, i+brain[i]+1)])`

`dp[n] = 0`，答案 `dp[0]`，用 64 位避免溢出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
