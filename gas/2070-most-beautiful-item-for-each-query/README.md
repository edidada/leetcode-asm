# 2070. Most Beautiful Item for Each Query（GAS 版）

[LeetCode](https://leetcode.com/problems/most-beautiful-item-for-each-query/)

## 思路

把价格与美丽值打包成 64 位键排序，前缀最大美丽值后每个查询二分最后一个价格不超过 query 的物品。

## GAS 要点

- 键为 (price<<32)|beauty；二分找到插入点后取前一项的前缀最大值。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n+q) log n)
- 空间：O(n)
