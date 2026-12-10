# 1403. Minimum Subsequence in Non-Increasing Order（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-subsequence-in-non-increasing-order/)

## 思路

把数组降序排序，依次取前缀，直到前缀和严格大于剩余元素之和。

## GAS 要点

- 选择排序降序排列后，用 2*前缀和 与总和比较，省去除法。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
