# 1749. Maximum Absolute Sum of Any Subarray（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-absolute-sum-of-any-subarray/)

## 思路

任意子数组和等于两个前缀和之差，因此最大绝对值等于最大前缀和减最小前缀和。

## GAS 要点

- 前缀和、最大值、最小值三者同步更新，最后一减即得答案。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
