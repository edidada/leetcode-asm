# 2951. Find the Peaks（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-peaks/)

## 思路

峰值定义为严格大于左右相邻元素的内部下标。遍历 `1..n-2`，同时比较 `mountain[i]` 与 `mountain[i-1]`、`mountain[i+1]`，满足条件就把下标写入静态结果数组。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(结果数量)

