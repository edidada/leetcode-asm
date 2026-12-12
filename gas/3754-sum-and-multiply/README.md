# 3754. Sum and Multiply（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-and-multiply/)

## 思路

按位拼出不含 0 的数 x（跳过 0 位），同时累加数字和，最后返回 x * sum。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(log n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
