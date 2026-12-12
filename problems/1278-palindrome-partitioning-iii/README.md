# 1278. Palindrome Partitioning III

[LeetCode](https://leetcode.com/problems/palindrome-partitioning-iii/)

## 思路

两步 DP：

1. `cost[i][j]`：把子串 `s[i..j]` 变成回文的最少改动数。按长度递增：
   `cost[i][j] = cost[i+1][j-1] + (s[i] != s[j])`。
2. `dp[m][i]`：把前 `i` 个字符切成 `m` 段回文的最小总改动：
   `dp[m][i] = min_{j} (dp[m-1][j] + cost[j][i-1])`，其中 `j` 从 `m-1` 到 `i-1`。

答案取 `dp[k][n]`。

## 复杂度

- 时间：O(k n^2)
- 空间：O(n^2)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
