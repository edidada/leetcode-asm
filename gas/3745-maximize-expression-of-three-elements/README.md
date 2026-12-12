# 3745. Maximize Expression of Three Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-expression-of-three-elements/)

## 思路

a + b - c 要最大，就取最大的两个数当 a、b，最小的数当 c（下标不同，排序后取首尾即可）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
