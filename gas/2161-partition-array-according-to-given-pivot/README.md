# 2161. Partition Array According to Given Pivot（GAS 版）

[LeetCode](https://leetcode.com/problems/partition-array-according-to-given-pivot/)

## 思路

先统计小于 `pivot` 和等于 `pivot` 的元素个数，从而确定三段在结果数组中的起始位置。再遍历原数组，把每个元素依次写入对应段，保证各段内部保持原来的相对顺序。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（结果数组）

