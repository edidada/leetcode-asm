# 1802. Maximum Value at a Given Index in a Bounded Array（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-value-at-a-given-index-in-a-bounded-array/)

## 思路

二分峰值 v，检查以 v 为峰值时的最小总和是否不超过 maxSum。

## GAS 要点

- 单侧 len 个元素的最小和分两种情况：len 不超过 peak-1 时是等差数列，否则剩余全为 1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log maxSum)
- 空间：O(1)
