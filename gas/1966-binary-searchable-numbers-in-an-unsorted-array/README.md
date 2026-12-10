# 1966. Binary Searchable Numbers in an Unsorted Array（GAS 版）

[LeetCode](https://leetcode.com/problems/binary-searchable-numbers-in-an-unsorted-array/)

## 思路

某元素左侧都不大于它、右侧都不小于它时，二分必命中；预处理后缀最小值后顺序扫描。

## GAS 要点

- 用前缀最大值与后缀最小值同时约束；前缀最大值初值为 INT_MIN。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
