# 1749. Maximum Absolute Sum of Any Subarray

[LeetCode](https://leetcode.com/problems/maximum-absolute-sum-of-any-subarray/)

## 思路

任意子数组和可以写成两个前缀和之差。扫描一遍数组，维护前缀和的最大值与最小值，
最大子数组绝对值就是 `max_prefix - min_prefix`（空前缀和 0 也参与统计）。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
