# 1689. Partitioning Into Minimum Number Of Deci-Binary Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/partitioning-into-minimum-number-of-deci-binary-numbers/)

## 思路

deci-binary 每位只能是 0 或 1，答案就是字符串中最大的数字。

## GAS 要点

- 逐字符减 48 后与当前最大值比较。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
