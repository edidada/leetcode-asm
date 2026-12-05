# 2784. Check if Array is Good

[LeetCode](https://leetcode.com/problems/check-if-array-is-good/)

## 思路

长度为 n 的好数组正是 `[1, 2, ..., n-1, n-1]` 的任意排列。用计数数组统计每个值：任何元素必须落在 `1..n-1`，最大值 `n-1` 必须出现两次，其余 `1..n-2` 各出现一次。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
