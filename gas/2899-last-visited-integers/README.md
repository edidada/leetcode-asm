# 2899. Last Visited Integers（GAS 版）

[LeetCode](https://leetcode.com/problems/last-visited-integers/)

## 思路

用栈保存遇到的正整数（最近的在上），并记录连续 -1 的个数 k。遇到 -1 时若 `k <= 栈深`，倒数第 k 个正整数就是答案，否则答案是 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
