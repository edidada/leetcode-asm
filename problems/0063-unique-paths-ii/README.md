# 63. Unique Paths II

[LeetCode](https://leetcode.com/problems/unique-paths-ii/)

## 思路

一维滚动 DP，遇到障碍格清零，否则等于上方与左邻之和。

## 复杂度

- 时间：O(m*n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
