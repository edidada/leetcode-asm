# 873. Length of Longest Fibonacci Subsequence

[LeetCode](https://leetcode.com/problems/length-of-longest-fibonacci-subsequence/)

## 思路

设 `dp[i][j]` 为以 `arr[i], arr[j]` 结尾的序列长度。枚举 `i<j`，在 `arr[0..i-1]` 里二分查找 `arr[j]-arr[i]`，找得到（下标 k）就让 `dp[i][j] = dp[k][i] + 1`（无前驱时置 2），全程取最大。

## 复杂度

- 时间：O(n² log n)
- 空间：O(n²)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
