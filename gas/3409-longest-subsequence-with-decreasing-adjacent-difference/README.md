# 3409. Longest Subsequence With Decreasing Adjacent Difference（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-subsequence-with-decreasing-adjacent-difference/)

## 思路

值域很小（<=300）。best[v][d] 表示以值 v 结尾且最后一段相邻差恰好为 d 的最长长度，suf[v][d] = max_{d'>=d} best[v][d']。处理新元素 x 时枚举上一个值 v，允许的新差 d = |x-v|，从 suf[v][d] 转移；由于 d <= 300，直接枚举 v 即可。每处理完 x 重算它那一行的后缀最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * 300)
- 空间：O(300^2)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
