# 1679. Max Number of K-Sum Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/max-number-of-k-sum-pairs/)

## 思路

排序后双指针：和小于 `k` 就左指针右移，大于就右指针左移，等于就配对并同时内移。配对和用 64 位比较，避免两数相加溢出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)（插入排序；生产实现应为 O(n log n)）
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
