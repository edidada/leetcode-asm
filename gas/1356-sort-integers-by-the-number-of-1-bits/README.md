# 1356. Sort Integers by The Number of 1 Bits（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-integers-by-the-number-of-1-bits/)

## 思路

统计每个数的 1 的个数，再按（1 的个数，数值）升序选择排序。

## GAS 要点

- 选择排序比较时先比 popcount 再比值，交换时两张表同步交换。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
