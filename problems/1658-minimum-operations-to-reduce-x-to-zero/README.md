# 1658. Minimum Operations to Reduce X to Zero

[LeetCode](https://leetcode.com/problems/minimum-operations-to-reduce-x-to-zero/)

## 思路

从两端删除元素，等价于在数组中保留一段连续子数组。被删除元素之和为
`x`，因此保留子数组的和应为 `total - x`。问题转化为求和为
`total - x` 的最长连续子数组。由于元素均为正数，可以用滑动窗口线性求解，
答案为 `n - 最长长度`。若 `total < x` 或找不到这样的子数组，返回 -1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
