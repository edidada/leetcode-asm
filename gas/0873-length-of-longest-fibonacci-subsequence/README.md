# 873. Length of Longest Fibonacci Subsequence（GAS 版）

[LeetCode](https://leetcode.com/problems/length-of-longest-fibonacci-subsequence/)

## 思路

设 `dp[i][j]` 为以 `arr[i], arr[j]` 结尾的序列长度。枚举 `i<j`，在 `arr[0..i-1]` 里二分查找 `arr[j]-arr[i]`，找得到（下标 k）就让 `dp[i][j] = dp[k][i] + 1`（无前驱时置 2），全程取最大。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² log n)
- 空间：O(n²)
