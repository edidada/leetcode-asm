# 2915. Length of the Longest Subsequence That Sums to Target（GAS 版）

[LeetCode](https://leetcode.com/problems/length-of-the-longest-subsequence-that-sums-to-target/)

## 思路

0/1 背包：dp[s] 表示和为 s 的最长子序列长度，初始 `dp[0] = 0`、其余为 -1（不可达）。

对每个数 v，倒序枚举 s 从 target 到 v：`dp[s] = max(dp[s], dp[s-v] + 1)`（dp[s-v] 可达时）。倒序保证每个数只用一次。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * target)
- 空间：O(target)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
