# 2653. Sliding Subarray Beauty（GAS 版）

[LeetCode](https://leetcode.com/problems/sliding-subarray-beauty/)

## 思路

值域为 `[-50, 50]`，用长度为 101 的计数数组维护滑动窗口。每个窗口线性扫描计数数组，找到第 `x` 小的值；若为负数则作为 beauty，否则为 0。移动窗口时更新两个端点的计数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * 101)
- 空间：O(n)（结果数组）

