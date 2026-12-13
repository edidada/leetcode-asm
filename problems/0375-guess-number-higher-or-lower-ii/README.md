# 375. Guess Number Higher or Lower II

[LeetCode](https://leetcode.com/problems/guess-number-higher-or-lower-ii/)

## 思路

区间 DP：`dp[i][j]` 为猜中区间 [i, j] 的最坏情况最小花费，枚举首猜位置 k，取 `k + max(dp[i][k-1], dp[k+1][j])` 的最小值，按区间长度递推。

## 复杂度

- 时间：O(n^3)
- 空间：O(n^2)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。