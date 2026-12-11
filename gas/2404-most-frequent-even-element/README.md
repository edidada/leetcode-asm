# 2404. Most Frequent Even Element（GAS 版）

[LeetCode](https://leetcode.com/problems/most-frequent-even-element/)

## 思路

使用长度 1001 的计数数组统计每个偶数（0..1000）出现的次数。按值从小到大扫描计数数组，只在出现次数严格大于当前最优时更新，因此出现次数相同时自然保留更小的值。若没有任何偶数出现则返回 -1。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)，V = 1001
- 空间：O(V)

