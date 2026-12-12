# 3105. Longest Strictly Increasing or Strictly Decreasing Subarray（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-strictly-increasing-or-strictly-decreasing-subarray/)

## 思路

遍历数组并同时维护两个长度：当前严格递增连续段的长度 `inc` 和严格递减连续段的长度 `dec`。相邻元素增大时 `inc++` 且 `dec` 重置为 1；减小时反之；相等时两者都重置为 1。过程中取最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

