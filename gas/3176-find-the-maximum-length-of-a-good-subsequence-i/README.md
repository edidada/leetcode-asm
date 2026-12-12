# 3176. Find the Maximum Length of a Good Subsequence I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-maximum-length-of-a-good-subsequence-i/)

## 思路

dp[i][t] 表示以 i 结尾、已经用了 t 次“相邻不等”的最长子序列长度。转移枚举前一个位置 p：若 nums[p]==nums[i] 不需要新的变化，否则消耗 1 次，取所有可行转移的最大值再加一。答案取全局最大。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 k)
- 空间：O(nk)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

