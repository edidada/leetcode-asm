# 2784. Check if Array is Good（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-array-is-good/)

## 思路

长度为 n 的好数组正是 `[1, 2, ..., n-1, n-1]` 的任意排列。用计数数组统计每个值：任何元素必须落在 `1..n-1`，最大值 `n-1` 必须出现两次，其余 `1..n-2` 各出现一次。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

