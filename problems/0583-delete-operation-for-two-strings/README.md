# 583. Delete Operation for Two Strings

[LeetCode](https://leetcode.com/problems/delete-operation-for-two-strings/)

## 思路

两个串最终都变成它们的最长公共子序列（LCS），所以答案是 `n + m - 2 * LCS`。LCS 用滚动两行 DP：字符相等取 `dp_prev[j-1] + 1`，否则取 `max(dp_prev[j], dp[j-1])`，每行结束交换两行指针。

## 复杂度

- 时间：O(n*m)
- 空间：O(m) 两行静态数组

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
