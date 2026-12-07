# 64. Minimum Path Sum

[LeetCode](https://leetcode.com/problems/minimum-path-sum/)

## 思路

一维滚动 DP：先算第一行前缀和，之后每格取上方与左邻的较小值再加自身。

## 复杂度

- 时间：O(m*n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
