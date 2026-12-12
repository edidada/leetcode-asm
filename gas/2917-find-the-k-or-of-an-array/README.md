# 2917. Find the K-or of an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-k-or-of-an-array/)

## 思路

逐比特统计：第 b 位在多少个元素里是 1，若不少于 k 就把结果该位置 1。数值不超过 2^31，扫 31 位即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(31 n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
