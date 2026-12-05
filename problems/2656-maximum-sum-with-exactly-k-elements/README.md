# 2656. Maximum Sum With Exactly K Elements

[LeetCode](https://leetcode.com/problems/maximum-sum-with-exactly-k-elements/)

## 思路

为了让和最大，每次都选数组中的最大值，操作后该值加一，因此选取的序列是 `max, max+1, ..., max+k-1`。总和为 `max * k + k * (k - 1) / 2`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
