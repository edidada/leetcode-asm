# 2965. Find Missing and Repeated Values（GAS 版）

[LeetCode](https://leetcode.com/problems/find-missing-and-repeated-values/)

## 思路

`n x n` 的网格本应恰好包含 `1..n²`。用计数数组统计每个数字出现次数：次数为 2 的是重复值，次数为 0 的是缺失值。按 `[repeated, missing]` 的顺序返回，结果放在静态数组中。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n²)

