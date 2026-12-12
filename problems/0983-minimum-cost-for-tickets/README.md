# 983. Minimum Cost For Tickets

[LeetCode](https://leetcode.com/problems/minimum-cost-for-tickets/)

## 思路

一年最多 365 天，直接按天做 DP。`dp[d]` 表示覆盖到第 d 天的最小花费：当天不出行就沿用 `dp[d-1]`；出行则取三种票价对应的 `dp[d-1]+c1`、`dp[d-7]+c7`、`dp[d-30]+c30` 的最小值（下标小于 0 时按 0 处理）。

## 复杂度

- 时间：O(365 + n)
- 空间：O(365)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。