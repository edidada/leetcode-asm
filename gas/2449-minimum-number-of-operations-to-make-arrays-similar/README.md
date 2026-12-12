# 2449. Minimum Number of Operations to Make Arrays Similar（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-make-arrays-similar/)

## 思路

操作在数组内部转移 2 个单位，因此只需按值配对：两数组分别升序排序后逐位取差值 `d`。

题面保证可行，于是 `d` 都是偶数，一次操作最多消掉 2 个单位的正差值，答案就是所有正差值之和除以 2。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
