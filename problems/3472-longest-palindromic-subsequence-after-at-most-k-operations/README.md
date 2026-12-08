# 3472. Longest Palindromic Subsequence After at Most K Operations

[LeetCode](https://leetcode.com/problems/longest-palindromic-subsequence-after-at-most-k-operations/)

## 思路

在经典最长回文子序列 DP 上增加一维修改次数预算。`dp[i][j][c]` 表示子串 `s[i..j]` 在最多 `c` 次操作下的最长回文子序列长度。

转移时可以选择丢掉左端、丢掉右端，或用 `dist(s[i], s[j])` 次操作把两端变成同一个字符后各取一个。`dist` 是环形字母表上的最短距离。

## 复杂度

- 时间：O(n^2 * k)
- 空间：O(n^2 * k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
