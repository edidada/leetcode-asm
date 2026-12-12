# 3044. Most Frequent Prime（GAS 版）

[LeetCode](https://leetcode.com/problems/most-frequent-prime/)

## 思路

从矩阵的每个格子出发，沿 8 个方向之一不断拼接数字。每次拼接后判断是否大于 10 且为素数，用计数数组统计频次。最后返回频次最高的素数，频次相同时取较大值；没有素数则返回 -1。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m n * 8 * max(m,n) * sqrt(V))
- 空间：O(V)

