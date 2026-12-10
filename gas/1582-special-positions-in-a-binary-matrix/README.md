# 1582. Special Positions in a Binary Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/special-positions-in-a-binary-matrix/)

## 思路

先统计每行、每列的和，再找出同时满足行和为 1、列和为 1 且值为 1 的位置。

## GAS 要点

- 行和、列和在同一趟扫描中累加，第二趟只在行和为 1 的行内检查。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(m+n)
