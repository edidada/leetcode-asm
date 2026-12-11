# 2656. Maximum Sum With Exactly K Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-sum-with-exactly-k-elements/)

## 思路

为了让和最大，每次都选数组中的最大值，操作后该值加一，因此选取的序列是 `max, max+1, ..., max+k-1`。总和为 `max * k + k * (k - 1) / 2`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

